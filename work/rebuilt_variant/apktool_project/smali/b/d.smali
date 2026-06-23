.class public Lb/d;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/rmapi/listener/CallbackListener;
.implements Landroid/rmapi/listener/RFID_Callbacklistener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lb/d$b;
    }
.end annotation


# static fields
.field private static x:Landroid/rmapi/listener/CallbackListener;

.field private static y:Landroid/rmapi/listener/RFID_Callbacklistener;

.field private static z:Landroid/rmapi/listener/Read_Callbacklistener;


# instance fields
.field private a:Landroid/serialport/SerialPort;

.field private b:Ljava/io/OutputStream;

.field private c:Ljava/io/InputStream;

.field private d:Lb/d$b;

.field private e:Ljava/lang/String;

.field private f:I

.field private g:Z

.field private h:I

.field private i:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private j:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private k:Z

.field private l:I

.field private m:I

.field private n:I

.field private o:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation
.end field

.field private p:[B

.field private q:I

.field private r:I

.field private s:I

.field private t:[B

.field private u:I

.field private v:Z

.field private w:La/f;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput v0, p0, Lb/d;->h:I

    .line 44
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lb/d;->i:Ljava/util/ArrayList;

    .line 45
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lb/d;->j:Ljava/util/ArrayList;

    .line 47
    iput-boolean v0, p0, Lb/d;->k:Z

    .line 156
    iput v0, p0, Lb/d;->m:I

    const/4 v1, 0x1

    .line 158
    iput v1, p0, Lb/d;->n:I

    .line 160
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lb/d;->o:Ljava/util/List;

    .line 419
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const v1, 0xfa000

    new-array v1, v1, [B

    .line 518
    iput-object v1, p0, Lb/d;->p:[B

    .line 519
    iput v0, p0, Lb/d;->q:I

    .line 520
    iput v0, p0, Lb/d;->r:I

    .line 521
    iput v0, p0, Lb/d;->s:I

    const/16 v1, 0x2800

    new-array v1, v1, [B

    .line 944
    iput-object v1, p0, Lb/d;->t:[B

    .line 945
    iput v0, p0, Lb/d;->u:I

    .line 1631
    iput-boolean v0, p0, Lb/d;->v:Z

    return-void
.end method

.method static synthetic a(Lb/d;I)I
    .locals 0

    .line 31
    iput p1, p0, Lb/d;->l:I

    return p1
.end method

.method static synthetic a(Lb/d;)Ljava/io/InputStream;
    .locals 0

    .line 31
    iget-object p0, p0, Lb/d;->c:Ljava/io/InputStream;

    return-object p0
.end method

.method private a(B)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/16 v0, 0x12

    if-eq p1, v0, :cond_2

    const/16 v0, 0x16

    if-eq p1, v0, :cond_1

    const/16 v0, 0x17

    if-eq p1, v0, :cond_0

    const-string p1, "\u9519\u8bef\u53c2\u6570\u5f02\u5e38"

    return-object p1

    :cond_0
    const-string p1, "\u5931\u8d25\uff1a\u6570\u636e\u8d85\u51fa\u4e32\u53e3\u6700\u5927\u4f20\u8f93\u957f\u5ea6"

    return-object p1

    :cond_1
    const-string p1, "\u5931\u8d25\uff1a\u6a21\u5757\u672a\u8fde\u63a5"

    return-object p1

    :cond_2
    const-string p1, "\u547d\u4ee4\u6267\u884c\u5b8c\u6210"

    return-object p1

    :cond_3
    const-string p1, "\u5931\u8d25\uff1a\u786c\u4ef6\u5e73\u53f0\u5185\u90e8\u9519\u8bef"

    return-object p1

    :cond_4
    const-string p1, "\u5931\u8d25\uff1a\u53c2\u6570\u503c\u9519\u8bef"

    return-object p1

    :cond_5
    const-string p1, "\u6210\u529f"

    return-object p1
.end method

.method static synthetic a(Lb/d;[B)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lb/d;->f([B)V

    return-void
.end method

.method static synthetic a(Lb/d;Z)Z
    .locals 0

    .line 31
    iput-boolean p1, p0, Lb/d;->v:Z

    return p1
.end method

.method static synthetic b(Lb/d;)I
    .locals 0

    .line 31
    iget p0, p0, Lb/d;->l:I

    return p0
.end method

.method public static b(B)Ljava/lang/String;
    .locals 2

    and-int/lit16 p0, p0, 0xff

    .line 1368
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    .line 1369
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    .line 1370
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private b([B)V
    .locals 3

    .line 259
    iget v0, p0, Lb/d;->m:I

    if-lez v0, :cond_6

    .line 260
    iget v0, p0, Lb/d;->h:I

    const/4 v1, 0x1

    const-string v2, "Data: "

    if-ne v0, v1, :cond_0

    .line 261
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u76d8\u70b9"

    invoke-static {v1, v0}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    invoke-direct {p0, p1}, Lb/d;->e([B)V

    goto/16 :goto_0

    :cond_0
    if-nez v0, :cond_1

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u8bbe\u7f6e"

    invoke-static {v1, v0}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    invoke-direct {p0, p1}, Lb/d;->d([B)V

    goto/16 :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 267
    invoke-direct {p0, p1}, Lb/d;->c([B)V

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u9501\u5b9a\u706d\u6d3b\u6807\u7b7e"

    invoke-static {v0, p1}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 270
    invoke-direct {p0, p1}, Lb/d;->j([B)V

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u5199\u6807\u7b7e"

    invoke-static {v0, p1}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const/4 v1, 0x4

    if-ne v0, v1, :cond_4

    .line 273
    invoke-direct {p0, p1}, Lb/d;->i([B)V

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u8bfb\u6807\u7b7e\u6570\u636e"

    invoke-static {v0, p1}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const/4 v1, 0x5

    if-ne v0, v1, :cond_5

    .line 276
    invoke-direct {p0, p1}, Lb/d;->h([B)V

    .line 277
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u64e6\u9664\u6807\u7b7e\u6570\u636e"

    invoke-static {v0, p1}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    :cond_5
    :goto_0
    invoke-direct {p0}, Lb/d;->e()V

    :cond_6
    return-void
.end method

.method private c(B)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const-string p1, "\u56fa\u4ef6\u63a5\u6536\u5931\u8d25"

    return-object p1

    :cond_1
    const-string p1, "\u4f20\u8f93\u6570\u636e\u4e22\u5931"

    return-object p1

    :cond_2
    const-string p1, "\u4f20\u8f93\u5df2\u53d6\u6d88"

    return-object p1

    :cond_3
    const-string p1, "\u56fa\u4ef6\u5199\u5165\u9519\u8bef"

    return-object p1

    :cond_4
    const-string p1, "\u56fa\u4ef6\u592a\u5927"

    return-object p1

    :cond_5
    const-string p1, "\u56fa\u4ef6\u5347\u7ea7\u6210\u529f"

    return-object p1
.end method

.method private c([B)V
    .locals 14

    if-nez p1, :cond_0

    return-void

    .line 711
    :cond_0
    array-length v0, p1

    new-array v1, v0, [B

    .line 712
    array-length v2, p1

    const/4 v3, 0x0

    invoke-static {p1, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 p1, 0x2

    .line 713
    aget-byte v2, v1, p1

    const/16 v4, 0x60

    const-string v5, "\u9501\u5b9a\u89e3\u9501\u6210\u529f"

    const/4 v6, 0x1

    const/4 v7, -0x1

    const/4 v8, 0x4

    const/4 v9, 0x3

    const-string v10, "\u9501\u5b9a\u89e3\u9501\u5931\u8d25"

    const/4 v11, 0x5

    if-ne v2, v4, :cond_4

    .line 714
    aget-byte p1, v1, v9

    add-int/2addr p1, v11

    if-ne p1, v0, :cond_3

    .line 715
    aget-byte p1, v1, v8

    if-nez p1, :cond_2

    .line 716
    aget-byte p1, v1, v11

    if-ne p1, v7, :cond_1

    .line 717
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v6, v5}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 719
    :cond_1
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v10}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 722
    :cond_2
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v10}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 724
    :cond_3
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v10}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 725
    :cond_4
    aget-byte v2, v1, p1

    const/16 v4, 0x61

    const-string v12, "\u706d\u6d3b\u6210\u529f"

    const-string v13, "\u706d\u6d3b\u5931\u8d25"

    if-ne v2, v4, :cond_8

    .line 726
    aget-byte p1, v1, v9

    add-int/2addr p1, v11

    if-ne p1, v0, :cond_7

    .line 727
    aget-byte p1, v1, v8

    if-nez p1, :cond_6

    .line 728
    aget-byte p1, v1, v11

    if-ne p1, v7, :cond_5

    .line 729
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v6, v12}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 731
    :cond_5
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v13}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 734
    :cond_6
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v13}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 736
    :cond_7
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v13}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 737
    :cond_8
    aget-byte v2, v1, p1

    const/16 v4, 0x41

    if-ne v2, v4, :cond_c

    .line 738
    aget-byte p1, v1, v9

    add-int/2addr p1, v11

    if-ne p1, v0, :cond_b

    .line 739
    aget-byte p1, v1, v8

    if-nez p1, :cond_a

    .line 740
    aget-byte p1, v1, v11

    if-ne p1, v7, :cond_9

    .line 741
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v6, v5}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 743
    :cond_9
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v10}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 746
    :cond_a
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v10}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 748
    :cond_b
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v10}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 749
    :cond_c
    aget-byte p1, v1, p1

    const/16 v2, 0x42

    if-ne p1, v2, :cond_10

    .line 750
    aget-byte p1, v1, v9

    add-int/2addr p1, v11

    if-ne p1, v0, :cond_f

    .line 751
    aget-byte p1, v1, v8

    if-nez p1, :cond_e

    .line 752
    aget-byte p1, v1, v11

    if-ne p1, v7, :cond_d

    .line 753
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v6, v12}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 755
    :cond_d
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v13}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 758
    :cond_e
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v13}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 760
    :cond_f
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v13}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 762
    :cond_10
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v0, "\u9501\u5b9a\u89e3\u9501\u706d\u6d3b\u5931\u8d25"

    invoke-interface {p1, v3, v0}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    :goto_0
    const-wide/16 v0, 0x2

    .line 764
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    return-void
.end method

.method static synthetic c(Lb/d;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lb/d;->v:Z

    return p0
.end method

.method static synthetic d(Lb/d;)La/f;
    .locals 0

    .line 31
    iget-object p0, p0, Lb/d;->w:La/f;

    return-object p0
.end method

.method private d([B)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_43

    .line 949
    iget-object v2, v0, Lb/d;->t:[B

    array-length v3, v1

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 950
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8c03\u8bd5: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ContentValues"

    invoke-static {v3, v2}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 951
    array-length v1, v1

    iput v1, v0, Lb/d;->u:I

    .line 952
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RecieveData: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lb/d;->u:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lb/d;->t:[B

    const/4 v5, 0x3

    aget-byte v2, v2, v5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 953
    iget v1, v0, Lb/d;->u:I

    iget-object v2, v0, Lb/d;->t:[B

    aget-byte v2, v2, v5

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-static {v2}, Lb/a;->b(Ljava/lang/Byte;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x5

    add-int/2addr v2, v3

    if-ne v1, v2, :cond_43

    .line 954
    iget v1, v0, Lb/d;->u:I

    new-array v2, v1, [B

    .line 956
    iget-object v6, v0, Lb/d;->t:[B

    invoke-static {v6, v4, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v1, 0x2

    .line 957
    aget-byte v6, v2, v1

    const/16 v7, -0x7d

    const/4 v8, 0x4

    const/4 v9, 0x1

    if-eq v6, v7, :cond_3e

    const/16 v7, -0x7c

    const/4 v10, 0x6

    if-eq v6, v7, :cond_35

    const/16 v7, -0x23

    if-eq v6, v7, :cond_31

    const/16 v7, -0x1a

    if-eq v6, v7, :cond_2f

    if-eq v6, v9, :cond_2d

    const/16 v7, 0xb

    const-string v11, ""

    if-eq v6, v7, :cond_28

    const/16 v7, 0x1f

    if-eq v6, v7, :cond_26

    const/16 v7, 0x4b

    if-eq v6, v7, :cond_24

    const/16 v7, 0x5d

    if-eq v6, v7, :cond_23

    const/16 v7, 0x6b

    if-eq v6, v7, :cond_24

    const/4 v7, -0x7

    const-string v12, "\u8bbe\u7f6e\u6210\u529f"

    const-string v13, "\u8bbe\u7f6e\u5931\u8d25"

    if-eq v6, v7, :cond_21

    const/4 v7, -0x6

    const/16 v14, 0x9

    const/16 v15, 0x8

    const/4 v1, 0x7

    const-string v5, ","

    if-eq v6, v7, :cond_1f

    const/16 v7, 0x16

    if-eq v6, v7, :cond_1d

    const/16 v7, 0x17

    if-eq v6, v7, :cond_1b

    const/16 v7, 0x21

    if-eq v6, v7, :cond_19

    const/16 v7, 0x22

    if-eq v6, v7, :cond_17

    const-string v7, "\u5931\u8d25"

    packed-switch v6, :pswitch_data_0

    packed-switch v6, :pswitch_data_1

    packed-switch v6, :pswitch_data_2

    packed-switch v6, :pswitch_data_3

    goto/16 :goto_1

    .line 984
    :pswitch_0
    aget-byte v6, v2, v8

    if-nez v6, :cond_0

    .line 985
    sget-object v4, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v2, v10

    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v1, v2, v1

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v1, v2, v15

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v9, v1}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 987
    :cond_0
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {v1, v4, v7}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 977
    :pswitch_1
    aget-byte v6, v2, v8

    if-nez v6, :cond_1

    .line 978
    sget-object v4, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v2, v10

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v1, v2, v1

    and-int/lit16 v1, v1, 0xff

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v1, v2, v15

    and-int/lit16 v1, v1, 0xff

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v1, v2, v14

    and-int/lit16 v1, v1, 0xff

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v9, v1}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 980
    :cond_1
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {v1, v4, v7}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 971
    :pswitch_2
    aget-byte v1, v2, v8

    if-nez v1, :cond_2

    .line 972
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u6210\u529f"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 974
    :cond_2
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {v1, v4, v7}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1203
    :pswitch_3
    aget-byte v1, v2, v8

    if-nez v1, :cond_3

    .line 1204
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    const-string v2, " \u5929\u7ebf\u64cd\u4f5c\u6210\u529f"

    .line 1205
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1207
    :cond_3
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5929\u7ebf\u64cd\u4f5c"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1236
    :pswitch_4
    aget-byte v1, v2, v8

    if-nez v1, :cond_9

    .line 1241
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    .line 1242
    aget-byte v2, v2, v3

    if-eqz v2, :cond_8

    if-eq v2, v9, :cond_7

    if-eq v2, v8, :cond_6

    if-eq v2, v3, :cond_5

    if-eq v2, v10, :cond_4

    goto/16 :goto_1

    :cond_4
    const-string v2, "\u5730\u57df\u7d22\u5f15\uff1a\u81ea\u5b9a\u4e49"

    .line 1261
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    :cond_5
    const-string v2, "\u5730\u57df\u7d22\u5f15\uff1aCHINA-1"

    .line 1257
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    :cond_6
    const-string v2, "\u5730\u57df\u7d22\u5f15\uff1aETSI"

    .line 1253
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    :cond_7
    const-string v2, "\u5730\u57df\u7d22\u5f15\uff1aFCC"

    .line 1249
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    :cond_8
    const-string v2, "\u5730\u57df\u7d22\u5f15\uff1aCHINA-2"

    .line 1245
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1266
    :cond_9
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8bfb\u53d6\u5c04\u9891\u5de5\u4f5c\u9891\u7387"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1228
    :pswitch_5
    aget-byte v1, v2, v8

    if-nez v1, :cond_a

    .line 1229
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    const-string v2, " \u8bbe\u7f6e\u5c04\u9891\u5de5\u4f5c\u9891\u7387\u6210\u529f"

    .line 1230
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1232
    :cond_a
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8bbe\u7f6e\u5c04\u9891\u5de5\u4f5c\u9891\u7387"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1219
    :pswitch_6
    aget-byte v1, v2, v8

    if-nez v1, :cond_b

    .line 1220
    aget-byte v1, v2, v3

    .line 1221
    sget-object v2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v2, :cond_43

    .line 1222
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u529f\u7387\u4e3a:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v9, v1}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1224
    :cond_b
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u83b7\u53d6\u5929\u7ebf\u529f\u7387"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1211
    :pswitch_7
    aget-byte v1, v2, v8

    if-nez v1, :cond_c

    .line 1212
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    const-string v2, " \u8bbe\u7f6e\u5929\u7ebf\u529f\u7387\u6210\u529f"

    .line 1213
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1215
    :cond_c
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8bbe\u7f6e\u5929\u7ebf"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1149
    :pswitch_8
    aget-byte v1, v2, v8

    if-nez v1, :cond_d

    .line 1150
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    const-string v2, "\u91cd\u542f\u6210\u529f"

    .line 1151
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1153
    :cond_d
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u91cd\u542f"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1296
    :pswitch_9
    aget-byte v1, v2, v8

    if-nez v1, :cond_43

    .line 1297
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    .line 1298
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u83b7\u53d6\u6e29\u5ea6:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1287
    :pswitch_a
    aget-byte v1, v2, v8

    if-nez v1, :cond_e

    .line 1288
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    const-string v2, " \u6e29\u5ea6\u8bbe\u7f6e\u6210\u529f"

    .line 1289
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1292
    :cond_e
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u6e29\u5ea6\u8bbe\u7f6e\u5931\u8d25\uff0c\u6a21\u5757\u4e0d\u652f\u6301\u8be5\u503c"

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1303
    :pswitch_b
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    .line 1304
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " \u56fa\u4ef6"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->c(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1122
    :pswitch_c
    aget-byte v5, v2, v8

    if-nez v5, :cond_f

    .line 1123
    aget-byte v4, v2, v10

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    aget-byte v1, v2, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    add-int/2addr v4, v1

    aget-byte v1, v2, v15

    and-int/lit16 v1, v1, 0xff

    shl-int/2addr v1, v15

    add-int/2addr v4, v1

    aget-byte v1, v2, v14

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v4, v1

    .line 1124
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    .line 1125
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u76d8\u70b9\u8f6e\u7a7a\u95f4\u9694\u6b21\u6570:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v3

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\r\n\u76d8\u70b9\u8f6e\u7a7a\u5ef6\u65f6:"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "ms"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1128
    :cond_f
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u83b7\u53d6\u76d8\u70b9\u5360\u7a7a\u6bd4"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1115
    :pswitch_d
    aget-byte v1, v2, v8

    if-nez v1, :cond_10

    .line 1116
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u76d8\u70b9\u5360\u7a7a\u6bd4\u8bbe\u7f6e\u6210\u529f"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1118
    :cond_10
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8bbe\u7f6e\u76d8\u70b9\u5360\u7a7a\u6bd4"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1132
    :pswitch_e
    aget-byte v1, v2, v8

    if-nez v1, :cond_11

    .line 1133
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    const-string v2, "\u6062\u590d\u51fa\u5382\u8bbe\u7f6e\u6210\u529f"

    .line 1134
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1136
    :cond_11
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u6062\u590d\u51fa\u5382\u8bbe\u7f6e"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1140
    :pswitch_f
    aget-byte v1, v2, v8

    if-nez v1, :cond_12

    .line 1141
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    const-string v2, "\u4fdd\u5b58\u53c2\u6570\u6210\u529f"

    .line 1142
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1144
    :cond_12
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u4fdd\u5b58\u53c2\u6570"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 996
    :pswitch_10
    aget-byte v1, v2, v8

    if-nez v1, :cond_13

    .line 997
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {v1, v9, v12}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 999
    :cond_13
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {v1, v4, v13}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1045
    :pswitch_11
    aget-byte v3, v2, v8

    if-nez v3, :cond_15

    const/4 v3, 0x3

    .line 1047
    aget-byte v3, v2, v3

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-static {v3}, Lb/a;->b(Ljava/lang/Byte;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    sub-int/2addr v3, v9

    .line 1048
    div-int/2addr v3, v8

    move v6, v4

    :goto_0
    if-ge v6, v3, :cond_14

    const/4 v7, 0x2

    new-array v8, v7, [B

    new-array v10, v7, [B

    mul-int/lit8 v12, v6, 0x4

    add-int/lit8 v13, v12, 0x5

    .line 1053
    invoke-static {v2, v13, v8, v4, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v12, v1

    .line 1054
    invoke-static {v2, v12, v10, v4, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1056
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v8, v7}, Lb/a;->a([BI)I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v10, v7}, Lb/a;->a([BI)I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1058
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1060
    :cond_14
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {v1, v9, v11}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1063
    :cond_15
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u9891\u70b9\u83b7\u53d6\u5931\u8d25"

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1040
    :pswitch_12
    aget-byte v1, v2, v8

    if-nez v1, :cond_16

    .line 1041
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u9891\u70b9\u8bbe\u7f6e\u6210\u529f"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1042
    :cond_16
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u9891\u70b9\u8bbe\u7f6e\u5931\u8d25"

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 965
    :cond_17
    aget-byte v1, v2, v8

    if-nez v1, :cond_18

    .line 966
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u76d8\u70b9\u8fd4\u56de\u6570\u636e:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 967
    :cond_18
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u76d8\u70b9\u8fd4\u56de\u6570\u636e\u83b7\u53d6\u5931\u8d25"

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 959
    :cond_19
    aget-byte v1, v2, v8

    if-nez v1, :cond_1a

    .line 960
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u76d8\u70b9\u8fd4\u56de\u6570\u636e\u8bbe\u7f6e\u6210\u529f"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 962
    :cond_1a
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u76d8\u70b9\u8fd4\u56de\u6570\u636e\u8bbe\u7f6e\u5931\u8d25"

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1022
    :cond_1b
    aget-byte v2, v2, v8

    if-nez v2, :cond_1c

    const/4 v2, 0x2

    new-array v6, v2, [B

    new-array v7, v2, [B

    .line 1025
    iget-object v8, v0, Lb/d;->t:[B

    invoke-static {v8, v3, v6, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1026
    iget-object v3, v0, Lb/d;->t:[B

    invoke-static {v3, v1, v7, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1027
    invoke-static {v6, v2}, Lb/a;->a([BI)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 1028
    invoke-static {v7, v2}, Lb/a;->a([BI)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 1029
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v6, v2}, Lb/a;->a([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7, v2}, Lb/a;->a([BI)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1031
    :cond_1c
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u5360\u7a7a\u6bd4\u83b7\u53d6\u5931\u8d25"

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1034
    :cond_1d
    aget-byte v1, v2, v8

    if-nez v1, :cond_1e

    .line 1035
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u5360\u7a7a\u6bd4\u8bbe\u7f6e\u6210\u529f"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1037
    :cond_1e
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u5360\u7a7a\u6bd4\u8bbe\u7f6e\u5931\u8d25"

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1003
    :cond_1f
    aget-byte v6, v2, v8

    if-nez v6, :cond_20

    .line 1004
    sget-object v4, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v3, v2, v10

    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v1, v2, v1

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v1, v2, v15

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v1, v2, v14

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    aget-byte v1, v2, v1

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v9, v1}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1006
    :cond_20
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u83b7\u53d6\u5931\u8d25"

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1009
    :cond_21
    aget-byte v1, v2, v8

    if-nez v1, :cond_22

    .line 1010
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {v1, v9, v12}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1011
    :cond_22
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {v1, v4, v13}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1329
    :cond_23
    aget-byte v1, v2, v8

    if-nez v1, :cond_43

    .line 1330
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u5df2\u505c\u6b62"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1271
    :cond_24
    aget-byte v1, v2, v8

    if-nez v1, :cond_25

    .line 1272
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    const-string v2, "\u9009\u62e9\u6807\u7b7e\u6210\u529f"

    .line 1274
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1281
    :cond_25
    iget-boolean v1, v0, Lb/d;->k:Z

    xor-int/2addr v1, v9

    iput-boolean v1, v0, Lb/d;->k:Z

    .line 1282
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u64cd\u4f5c\u6807\u7b7e"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 991
    :cond_26
    aget-byte v1, v2, v8

    if-nez v1, :cond_27

    .line 992
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u76d8\u70b9\u6a21\u5f0f:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 993
    :cond_27
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u76d8\u70b9\u6a21\u5f0f\u83b7\u53d6\u5931\u8d25"

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1182
    :cond_28
    aget-byte v1, v2, v3

    if-eq v1, v9, :cond_2b

    const/4 v3, 0x2

    if-eq v1, v3, :cond_29

    goto/16 :goto_1

    .line 1192
    :cond_29
    aget-byte v1, v2, v8

    if-nez v1, :cond_2a

    .line 1193
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-byte v2, v2, v10

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1195
    :cond_2a
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u534f\u8bae\u63a9\u7801\u83b7\u53d6\u5931\u8d25"

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1184
    :cond_2b
    aget-byte v1, v2, v8

    if-nez v1, :cond_2c

    .line 1185
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    const-string v2, "\u534f\u8bae\u63a9\u7801\u8bbe\u7f6e\u6210\u529f"

    .line 1186
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1188
    :cond_2c
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u534f\u8bae\u63a9\u7801\u8bbe\u7f6e\u5931\u8d25"

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1157
    :cond_2d
    aget-byte v1, v2, v8

    if-nez v1, :cond_2e

    const/16 v1, 0x20

    new-array v5, v1, [B

    .line 1159
    invoke-static {v2, v3, v5, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v3, v1, [B

    const/16 v6, 0x25

    .line 1161
    invoke-static {v2, v6, v3, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v1, 0x14

    new-array v6, v1, [B

    const/16 v7, 0x45

    .line 1163
    invoke-static {v2, v7, v6, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v1, v10, [B

    .line 1166
    new-instance v2, Ljava/lang/String;

    invoke-static {v5}, Lb/a;->b([B)[B

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v2, v4, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 1168
    new-instance v4, Ljava/lang/String;

    invoke-static {v3}, Lb/a;->b([B)[B

    move-result-object v3

    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v4, v3, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 1170
    new-instance v3, Ljava/lang/String;

    invoke-static {v6}, Lb/a;->b([B)[B

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v3, v5, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 1172
    sget-object v5, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "HardVer:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",FirmVer:"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",SN_code:"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",MAC:"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1175
    invoke-static {v1}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1172
    invoke-interface {v5, v9, v1}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1178
    :cond_2e
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8bfb\u53d6\u6a21\u5757INFO"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1014
    :cond_2f
    aget-byte v1, v2, v8

    if-nez v1, :cond_30

    const/4 v1, 0x2

    new-array v5, v1, [B

    .line 1016
    invoke-static {v2, v3, v5, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1017
    sget-object v2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-static {v5, v1}, Lb/a;->a([BI)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v9, v1}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1018
    :cond_30
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u56de\u6ce2\u635f\u8017\u83b7\u53d6\u5931\u8d25"

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1308
    :cond_31
    aget-byte v1, v2, v8

    const/4 v5, -0x1

    if-eq v1, v5, :cond_34

    if-eqz v1, :cond_33

    if-eq v1, v9, :cond_32

    goto/16 :goto_1

    .line 1317
    :cond_32
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    const-string v2, " \u65e5\u5fd7\u53c2\u6570\u503c\u9519\u8bef\u6216\u8d8a\u754c"

    .line 1318
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1310
    :cond_33
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    .line 1311
    aget-byte v1, v2, v3

    new-array v3, v1, [B

    .line 1312
    invoke-static {v2, v10, v3, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1313
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " \u65e5\u5fd7"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1322
    :cond_34
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz v1, :cond_43

    const-string v2, " \u65e5\u5fd7\u6ca1\u6709\u66f4\u591a\u65e5\u5fd7\u6570\u636e\u4e86"

    .line 1323
    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1084
    :cond_35
    aget-byte v1, v2, v8

    if-nez v1, :cond_3d

    .line 1085
    aget-byte v1, v2, v3

    if-nez v1, :cond_3a

    .line 1086
    aget-byte v1, v2, v10

    if-eqz v1, :cond_39

    if-eq v1, v9, :cond_38

    const/4 v2, 0x2

    if-eq v1, v2, :cond_37

    const/4 v2, 0x3

    if-eq v1, v2, :cond_36

    goto/16 :goto_1

    .line 1097
    :cond_36
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u534f\u8bae\u4ee3\u7801\uff1aISO 18000-63\u94fe\u8def\u6a21\u5f0f\u7d22\u5f15:320 Khz Miller4\uff0cTari = 6.25 us"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1094
    :cond_37
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u534f\u8bae\u4ee3\u7801\uff1aISO 18000-63\u94fe\u8def\u6a21\u5f0f\u7d22\u5f15:250 Khz FM0\uff0cTari = 12.5 us"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1091
    :cond_38
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u534f\u8bae\u4ee3\u7801\uff1aISO 18000-63\u94fe\u8def\u6a21\u5f0f\u7d22\u5f15:160 Khz Miller8\uff0cTari = 12.5 us"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1088
    :cond_39
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u534f\u8bae\u4ee3\u7801\uff1aISO 18000-63\u94fe\u8def\u6a21\u5f0f\u7d22\u5f15:160 KHz, FM0\uff0cTari = 12.5 us"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 1100
    :cond_3a
    aget-byte v1, v2, v3

    const/4 v3, 0x2

    if-ne v1, v3, :cond_43

    .line 1101
    aget-byte v1, v2, v10

    if-eqz v1, :cond_3c

    if-eq v1, v9, :cond_3b

    goto/16 :goto_1

    .line 1106
    :cond_3b
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u534f\u8bae\u4ee3\u7801\uff1aGJB 7737.1\u94fe\u8def\u6a21\u5f0f\u7d22\u5f15:320KHz,Miller4\uff0cTari=12.5us"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_1

    .line 1103
    :cond_3c
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u534f\u8bae\u4ee3\u7801\uff1aGJB 7737.1\u94fe\u8def\u6a21\u5f0f\u7d22\u5f15:160KHz,FM0\uff0cTari=6.25us"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_1

    .line 1111
    :cond_3d
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u83b7\u53d6\u94fe\u8def\u53c2\u6570"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_1

    .line 1067
    :cond_3e
    aget-byte v1, v2, v8

    if-nez v1, :cond_42

    .line 1068
    aget-byte v1, v2, v3

    if-eqz v1, :cond_41

    if-eq v1, v9, :cond_40

    const/4 v2, 0x2

    if-eq v1, v2, :cond_3f

    goto :goto_1

    .line 1076
    :cond_3f
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u8bbe\u7f6e\u6210\u529f\uff0c\u534f\u8bae\u4ee3\u7801\uff1aGJB 7377.1"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_1

    .line 1073
    :cond_40
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u8bbe\u7f6e\u6210\u529f\uff0c\u534f\u8bae\u4ee3\u7801\uff1aGB/T 29768"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_1

    .line 1070
    :cond_41
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string v2, "\u8bbe\u7f6e\u6210\u529f\uff0c\u534f\u8bae\u4ee3\u7801\uff1aISO 18000-63"

    invoke-interface {v1, v9, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_1

    .line 1080
    :cond_42
    sget-object v1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8bbe\u7f6e\u94fe\u8def\u53c2\u6570"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v8

    invoke-direct {v0, v2}, Lb/d;->a(B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    :cond_43
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch -0x79
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x3
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0xe
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1b
        :pswitch_12
        :pswitch_11
        :pswitch_10
    .end packed-switch
.end method

.method private e()V
    .locals 1

    const/4 v0, 0x0

    .line 216
    iput v0, p0, Lb/d;->m:I

    return-void
.end method

.method private e([B)V
    .locals 16

    move-object/from16 v0, p1

    if-nez v0, :cond_0

    return-void

    .line 346
    :cond_0
    array-length v1, v0

    new-array v2, v1, [B

    .line 347
    array-length v3, v0

    const/4 v4, 0x0

    invoke-static {v0, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v0, 0x2

    .line 348
    aget-byte v3, v2, v0

    const/16 v5, 0x5c

    const/16 v6, 0x10

    const-string v7, "\u76d8\u70b9\u7ed3\u675f"

    const/4 v8, 0x7

    const/4 v9, 0x6

    const/16 v11, 0xf

    const/4 v12, 0x3

    const-string v13, "\u76d8\u70b9\u5931\u8d25"

    const/4 v14, 0x4

    const-string v15, ","

    const/4 v10, 0x1

    if-ne v3, v5, :cond_6

    .line 349
    aget-byte v3, v2, v12

    add-int/lit8 v3, v3, 0x5

    if-ne v3, v1, :cond_a

    .line 350
    aget-byte v1, v2, v14

    if-nez v1, :cond_4

    new-array v1, v10, [B

    .line 352
    invoke-static {v2, v9, v1, v4, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 353
    invoke-static {v1, v10}, Lb/a;->a([BI)I

    move-result v1

    new-array v3, v0, [B

    .line 355
    invoke-static {v2, v8, v3, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 356
    aget-byte v5, v2, v11

    and-int/lit16 v5, v5, 0xff

    if-eqz v5, :cond_3

    .line 358
    new-array v7, v5, [B

    .line 359
    invoke-static {v2, v6, v7, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v6, v0, [B

    const/16 v8, 0xd

    .line 361
    invoke-static {v2, v8, v6, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 362
    aget-byte v6, v2, v12

    add-int/lit8 v8, v5, 0xc

    add-int/2addr v8, v10

    const-string v9, " ,"

    if-ge v6, v8, :cond_1

    .line 363
    sget-object v0, Lb/d;->y:Landroid/rmapi/listener/RFID_Callbacklistener;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lb/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lb/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v10, v1}, Landroid/rmapi/listener/RFID_Callbacklistener;->rfid_Callback(ZLjava/lang/String;)V

    goto/16 :goto_0

    :cond_1
    add-int/2addr v5, v11

    add-int/lit8 v6, v5, 0x1

    .line 366
    aget-byte v6, v2, v6

    and-int/lit16 v6, v6, 0xff

    if-nez v6, :cond_2

    .line 368
    sget-object v0, Lb/d;->y:Landroid/rmapi/listener/RFID_Callbacklistener;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lb/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lb/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v10, v1}, Landroid/rmapi/listener/RFID_Callbacklistener;->rfid_Callback(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 370
    :cond_2
    new-array v8, v6, [B

    add-int/2addr v5, v0

    .line 371
    invoke-static {v2, v5, v8, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 372
    sget-object v0, Lb/d;->y:Landroid/rmapi/listener/RFID_Callbacklistener;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v8}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lb/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lb/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lb/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v10, v1}, Landroid/rmapi/listener/RFID_Callbacklistener;->rfid_Callback(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 375
    :cond_3
    sget-object v0, Lb/d;->y:Landroid/rmapi/listener/RFID_Callbacklistener;

    invoke-interface {v0, v4, v13}, Landroid/rmapi/listener/RFID_Callbacklistener;->rfid_Callback(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 376
    :cond_4
    aget-byte v0, v2, v14

    const/16 v1, 0x12

    if-ne v0, v1, :cond_5

    .line 377
    sget-object v0, Lb/d;->y:Landroid/rmapi/listener/RFID_Callbacklistener;

    invoke-interface {v0, v10, v7}, Landroid/rmapi/listener/RFID_Callbacklistener;->rfid_Callback(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 379
    :cond_5
    sget-object v0, Lb/d;->y:Landroid/rmapi/listener/RFID_Callbacklistener;

    invoke-interface {v0, v4, v13}, Landroid/rmapi/listener/RFID_Callbacklistener;->rfid_Callback(ZLjava/lang/String;)V

    goto/16 :goto_0

    .line 382
    :cond_6
    aget-byte v3, v2, v0

    const/16 v5, 0x3c

    if-ne v3, v5, :cond_a

    .line 383
    aget-byte v3, v2, v12

    add-int/lit8 v3, v3, 0x5

    if-ne v3, v1, :cond_a

    .line 384
    aget-byte v1, v2, v14

    if-nez v1, :cond_8

    new-array v1, v10, [B

    .line 386
    invoke-static {v2, v9, v1, v4, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 387
    invoke-static {v1, v10}, Lb/a;->a([BI)I

    move-result v1

    new-array v3, v0, [B

    .line 389
    invoke-static {v2, v8, v3, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 390
    aget-byte v0, v2, v11

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_7

    .line 392
    new-array v5, v0, [B

    .line 393
    invoke-static {v2, v6, v5, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 395
    sget-object v0, Lb/d;->y:Landroid/rmapi/listener/RFID_Callbacklistener;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tid = null,"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lb/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lb/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v10, v1}, Landroid/rmapi/listener/RFID_Callbacklistener;->rfid_Callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 396
    :cond_7
    sget-object v0, Lb/d;->y:Landroid/rmapi/listener/RFID_Callbacklistener;

    invoke-interface {v0, v4, v13}, Landroid/rmapi/listener/RFID_Callbacklistener;->rfid_Callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 397
    :cond_8
    aget-byte v0, v2, v14

    const/16 v1, 0x12

    if-ne v0, v1, :cond_9

    .line 398
    sget-object v0, Lb/d;->y:Landroid/rmapi/listener/RFID_Callbacklistener;

    invoke-interface {v0, v10, v7}, Landroid/rmapi/listener/RFID_Callbacklistener;->rfid_Callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 400
    :cond_9
    sget-object v0, Lb/d;->y:Landroid/rmapi/listener/RFID_Callbacklistener;

    invoke-interface {v0, v4, v13}, Landroid/rmapi/listener/RFID_Callbacklistener;->rfid_Callback(ZLjava/lang/String;)V

    :cond_a
    :goto_0
    return-void
.end method

.method static synthetic f()Landroid/rmapi/listener/CallbackListener;
    .locals 1

    .line 31
    sget-object v0, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    return-object v0
.end method

.method private f([B)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    .line 165
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_7

    .line 166
    iget v2, p0, Lb/d;->n:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_1

    .line 167
    aget-byte v2, p1, v1

    const/16 v4, -0x43

    if-ne v2, v4, :cond_6

    .line 168
    iget-object v2, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 169
    iget-object v2, p0, Lb/d;->o:Ljava/util/List;

    aget-byte v4, p1, v1

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    iput v3, p0, Lb/d;->n:I

    goto/16 :goto_2

    :cond_1
    if-ne v2, v3, :cond_6

    .line 173
    iget-object v2, p0, Lb/d;->o:Ljava/util/List;

    aget-byte v3, p1, v1

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    iget-object v2, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x3

    if-le v2, v3, :cond_6

    .line 175
    iget-object v2, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    invoke-static {v2}, Lb/a;->b(Ljava/lang/Byte;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_2

    .line 178
    iget-object v3, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 179
    iput v4, p0, Lb/d;->n:I

    .line 183
    :cond_2
    iget-object v3, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v2, v2, 0x5

    const-string v5, "ContentValues"

    if-ne v3, v2, :cond_5

    .line 184
    iget-object v2, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-array v3, v2, [B

    move v6, v0

    .line 185
    :goto_1
    iget-object v7, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_3

    .line 186
    iget-object v7, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Byte;

    invoke-virtual {v7}, Ljava/lang/Byte;->byteValue()B

    move-result v7

    aput-byte v7, v3, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v6, v2, -0x1

    .line 188
    new-array v7, v6, [B

    .line 189
    invoke-static {v3, v0, v7, v0, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 191
    invoke-static {v7}, Lb/d;->g([B)B

    move-result v7

    .line 192
    aget-byte v6, v3, v6

    if-ne v7, v6, :cond_4

    .line 193
    new-array v2, v2, [B

    .line 196
    iget-object v2, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 197
    iput v4, p0, Lb/d;->m:I

    .line 198
    iput v4, p0, Lb/d;->n:I

    .line 199
    invoke-direct {p0, v3}, Lb/d;->b([B)V

    goto :goto_2

    .line 201
    :cond_4
    iget-object v2, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 202
    iput v4, p0, Lb/d;->n:I

    const-string v2, "RecieveInputStreamData: currentMsg.clear"

    .line 203
    invoke-static {v5, v2}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 205
    :cond_5
    iget-object v3, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v2, :cond_6

    .line 206
    iget-object v2, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 207
    iput v4, p0, Lb/d;->n:I

    const-string v2, "RecieveInputStreamData: currentMsg.clear3"

    .line 208
    invoke-static {v5, v2}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_7
    return-void
.end method

.method public static g([B)B
    .locals 3

    const/4 v0, 0x0

    .line 1377
    aget-byte v0, p0, v0

    const/4 v1, 0x1

    .line 1378
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 1379
    aget-byte v2, p0, v1

    xor-int/2addr v0, v2

    int-to-byte v0, v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1381
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getXor: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lb/d;->b(B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u6821\u9a8c"

    invoke-static {v1, p0}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method private g()V
    .locals 1

    const/4 v0, 0x1

    .line 291
    iput v0, p0, Lb/d;->h:I

    .line 293
    iput v0, p0, Lb/d;->n:I

    return-void
.end method

.method private h()V
    .locals 1

    const/4 v0, 0x4

    .line 412
    iput v0, p0, Lb/d;->h:I

    return-void
.end method

.method private h([B)V
    .locals 9

    .line 525
    iget-object v0, p0, Lb/d;->p:[B

    iget v1, p0, Lb/d;->q:I

    array-length v2, p1

    const/4 v3, 0x0

    invoke-static {p1, v3, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 526
    iget v0, p0, Lb/d;->q:I

    array-length p1, p1

    add-int/2addr v0, p1

    iput v0, p0, Lb/d;->q:I

    .line 528
    iget-object p1, p0, Lb/d;->p:[B

    add-int/lit8 v1, v0, -0x6

    aget-byte v2, p1, v1

    const/16 v4, -0x43

    if-ne v2, v4, :cond_5

    add-int/lit8 v2, v0, -0x5

    aget-byte v2, p1, v2

    if-nez v2, :cond_5

    add-int/lit8 v2, v0, -0x4

    aget-byte v2, p1, v2

    const/16 v4, 0x45

    if-ne v2, v4, :cond_5

    add-int/lit8 v2, v0, -0x3

    aget-byte v2, p1, v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_5

    add-int/lit8 v2, v0, -0x2

    aget-byte v2, p1, v2

    const/16 v5, 0x12

    if-ne v2, v5, :cond_5

    add-int/lit8 v2, v0, -0x1

    aget-byte v2, p1, v2

    const/16 v5, -0x15

    if-ne v2, v5, :cond_5

    const/4 v2, 0x6

    if-le v0, v2, :cond_4

    .line 533
    new-array v0, v1, [B

    .line 534
    invoke-static {p1, v3, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 536
    iput v3, p0, Lb/d;->s:I

    :goto_0
    iget p1, p0, Lb/d;->s:I

    if-ge p1, v1, :cond_5

    add-int/lit8 v2, p1, 0x3

    .line 537
    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    const/4 v5, 0x5

    add-int/2addr v2, v5

    iput v2, p0, Lb/d;->r:I

    .line 538
    new-array v6, v2, [B

    .line 539
    invoke-static {v0, p1, v6, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 p1, 0x4

    .line 541
    aget-byte v2, v6, p1

    if-nez v2, :cond_2

    aget-byte v2, v6, v5

    const/4 v7, -0x1

    if-ne v2, v7, :cond_0

    move v2, v4

    goto :goto_1

    :cond_0
    move v2, v3

    :goto_1
    aget-byte v7, v6, v5

    if-nez v7, :cond_1

    move v7, v4

    goto :goto_2

    :cond_1
    move v7, v3

    :goto_2
    or-int/2addr v2, v7

    if-eqz v2, :cond_2

    .line 542
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz p1, :cond_3

    const-string v2, "\u64e6\u9664\u6807\u7b7e\u6210\u529f"

    .line 543
    invoke-interface {p1, v4, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_3

    .line 546
    :cond_2
    sget-object v2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u64e6\u9664\u6807\u7b7e\u5931\u8d25Status\u5f02\u5e38\u7801\uff1a"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte p1, v6, p1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    invoke-static {p1}, Lb/a;->a(Ljava/lang/Byte;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "TagStatus\u5f02\u5e38\u7801\uff1a"

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte p1, v6, v5

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    invoke-static {p1}, Lb/a;->a(Ljava/lang/Byte;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, v3, p1}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    .line 536
    :cond_3
    :goto_3
    iget p1, p0, Lb/d;->r:I

    iget v2, p0, Lb/d;->s:I

    add-int/2addr p1, v2

    iput p1, p0, Lb/d;->s:I

    goto :goto_0

    .line 551
    :cond_4
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    if-eqz p1, :cond_5

    const-string v0, "\u64e6\u9664\u6807\u7b7e\u5931\u8d25"

    .line 552
    invoke-interface {p1, v3, v0}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    :cond_5
    return-void
.end method

.method private i()V
    .locals 1

    .line 563
    iget-object v0, p0, Lb/d;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x2

    .line 567
    iput v0, p0, Lb/d;->h:I

    return-void
.end method

.method private i([B)V
    .locals 12

    if-nez p1, :cond_0

    return-void

    .line 469
    :cond_0
    array-length v0, p1

    new-array v1, v0, [B

    .line 470
    array-length v2, p1

    const/4 v3, 0x0

    invoke-static {p1, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 p1, 0x2

    .line 471
    aget-byte v2, v1, p1

    const/16 v4, 0x5e

    const/4 v5, 0x1

    const/16 v6, 0xb

    const/4 v7, -0x1

    const/4 v8, 0x4

    const/4 v9, 0x3

    const-string v10, "\u8bfb\u53d6\u5931\u8d25"

    const/4 v11, 0x5

    if-ne v2, v4, :cond_3

    .line 472
    aget-byte v2, v1, v9

    add-int/2addr v2, v11

    if-ne v2, v0, :cond_6

    .line 473
    aget-byte v0, v1, v8

    if-nez v0, :cond_2

    .line 474
    aget-byte v0, v1, v11

    if-ne v0, v7, :cond_1

    .line 475
    aget-byte v0, v1, v6

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v2, v0, 0xc

    .line 476
    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    mul-int/2addr v2, p1

    .line 477
    new-array p1, v2, [B

    add-int/lit8 v0, v0, 0xd

    .line 478
    invoke-static {v1, v0, p1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 480
    sget-object v0, Lb/d;->z:Landroid/rmapi/listener/Read_Callbacklistener;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {p1}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lb/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/rmapi/listener/Read_Callbacklistener;->read_Callback(Ljava/lang/Boolean;Ljava/lang/String;)V

    goto :goto_0

    .line 481
    :cond_1
    aget-byte p1, v1, v11

    goto :goto_0

    .line 485
    :cond_2
    sget-object p1, Lb/d;->z:Landroid/rmapi/listener/Read_Callbacklistener;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0, v10}, Landroid/rmapi/listener/Read_Callbacklistener;->read_Callback(Ljava/lang/Boolean;Ljava/lang/String;)V

    goto :goto_0

    .line 488
    :cond_3
    aget-byte v2, v1, p1

    const/16 v4, 0x3e

    if-ne v2, v4, :cond_6

    .line 489
    aget-byte v2, v1, v9

    add-int/2addr v2, v11

    if-ne v2, v0, :cond_6

    .line 490
    aget-byte v0, v1, v8

    if-nez v0, :cond_5

    .line 491
    aget-byte v0, v1, v11

    if-ne v0, v7, :cond_4

    .line 492
    aget-byte v0, v1, v6

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v2, v0, 0xc

    .line 493
    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    mul-int/2addr v2, p1

    .line 494
    new-array p1, v2, [B

    add-int/lit8 v0, v0, 0xd

    .line 495
    invoke-static {v1, v0, p1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 497
    sget-object v0, Lb/d;->z:Landroid/rmapi/listener/Read_Callbacklistener;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {p1}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lb/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/rmapi/listener/Read_Callbacklistener;->read_Callback(Ljava/lang/Boolean;Ljava/lang/String;)V

    goto :goto_0

    .line 498
    :cond_4
    aget-byte p1, v1, v11

    const/16 v0, 0x12

    if-ne p1, v0, :cond_6

    .line 499
    sget-object p1, Lb/d;->z:Landroid/rmapi/listener/Read_Callbacklistener;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0, v10}, Landroid/rmapi/listener/Read_Callbacklistener;->read_Callback(Ljava/lang/Boolean;Ljava/lang/String;)V

    goto :goto_0

    .line 502
    :cond_5
    sget-object p1, Lb/d;->z:Landroid/rmapi/listener/Read_Callbacklistener;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0, v10}, Landroid/rmapi/listener/Read_Callbacklistener;->read_Callback(Ljava/lang/Boolean;Ljava/lang/String;)V

    :cond_6
    :goto_0
    return-void
.end method

.method private j()V
    .locals 1

    const/16 v0, 0x2800

    new-array v0, v0, [B

    .line 939
    iput-object v0, p0, Lb/d;->t:[B

    const/4 v0, 0x0

    .line 940
    iput v0, p0, Lb/d;->u:I

    .line 941
    iput v0, p0, Lb/d;->h:I

    return-void
.end method

.method private j([B)V
    .locals 12

    if-nez p1, :cond_0

    return-void

    .line 865
    :cond_0
    array-length v0, p1

    new-array v1, v0, [B

    .line 866
    array-length v2, p1

    const/4 v3, 0x0

    invoke-static {p1, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 p1, 0x2

    .line 867
    aget-byte v2, v1, p1

    const/16 v4, 0x5f

    const-string v5, "\u5199\u5165\u6210\u529f"

    const/4 v6, 0x1

    const/4 v7, -0x1

    const/4 v8, 0x4

    const/4 v9, 0x3

    const/4 v10, 0x5

    const-string v11, "\u5199\u5165\u5931\u8d25"

    if-ne v2, v4, :cond_4

    .line 868
    aget-byte p1, v1, v9

    add-int/2addr p1, v10

    if-ne p1, v0, :cond_3

    .line 869
    aget-byte p1, v1, v8

    if-nez p1, :cond_2

    .line 870
    aget-byte p1, v1, v10

    if-ne p1, v7, :cond_1

    .line 871
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v6, v5}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 873
    :cond_1
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v11}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 876
    :cond_2
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v11}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 878
    :cond_3
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v11}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 879
    :cond_4
    aget-byte p1, v1, p1

    const/16 v2, 0x3f

    if-ne p1, v2, :cond_8

    .line 880
    aget-byte p1, v1, v9

    add-int/2addr p1, v10

    if-ne p1, v0, :cond_7

    .line 881
    aget-byte p1, v1, v8

    if-nez p1, :cond_6

    .line 882
    aget-byte p1, v1, v10

    if-ne p1, v7, :cond_5

    .line 883
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v6, v5}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 885
    :cond_5
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v11}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 888
    :cond_6
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v11}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 890
    :cond_7
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v11}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    goto :goto_0

    .line 892
    :cond_8
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    invoke-interface {p1, v3, v11}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    :goto_0
    const-wide/16 v0, 0x2

    .line 894
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    return-void
.end method

.method private k()V
    .locals 1

    .line 780
    iget-object v0, p0, Lb/d;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x3

    .line 784
    iput v0, p0, Lb/d;->h:I

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 2168
    invoke-direct {p0}, Lb/d;->j()V

    .line 2169
    invoke-direct {p0}, Lb/d;->h()V

    .line 2170
    invoke-direct {p0}, Lb/d;->k()V

    .line 2171
    invoke-direct {p0}, Lb/d;->i()V

    .line 2172
    invoke-direct {p0}, Lb/d;->g()V

    .line 2173
    iget-object v0, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x1

    .line 2174
    iput v0, p0, Lb/d;->n:I

    .line 2175
    iput v0, p0, Lb/d;->h:I

    const-string v0, "BD005D00"

    .line 2177
    invoke-virtual {p0, v0}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(I)V
    .locals 2

    const/4 v0, 0x1

    .line 1603
    invoke-static {p1, v0}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p1

    .line 1604
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BD002001"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1605
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(IIIIIILandroid/rmapi/listener/CallbackListener;)V
    .locals 2

    .line 1690
    sput-object p7, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1691
    invoke-direct {p0}, Lb/d;->j()V

    .line 1692
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    .line 1693
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p7

    const-string v0, "0"

    const/4 v1, 0x1

    if-ne p7, v1, :cond_0

    .line 1694
    new-instance p7, Ljava/lang/StringBuilder;

    invoke-direct {p7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1696
    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    .line 1697
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p7

    if-ne p7, v1, :cond_1

    .line 1698
    new-instance p7, Ljava/lang/StringBuilder;

    invoke-direct {p7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1700
    :cond_1
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    .line 1701
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p7

    if-ne p7, v1, :cond_2

    .line 1702
    new-instance p7, Ljava/lang/StringBuilder;

    invoke-direct {p7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1704
    :cond_2
    invoke-static {p4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p4

    .line 1705
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p7

    if-ne p7, v1, :cond_3

    .line 1706
    new-instance p7, Ljava/lang/StringBuilder;

    invoke-direct {p7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 1708
    :cond_3
    invoke-static {p5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p5

    .line 1709
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p7

    if-ne p7, v1, :cond_4

    .line 1710
    new-instance p7, Ljava/lang/StringBuilder;

    invoke-direct {p7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    .line 1712
    :cond_4
    invoke-static {p6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p6

    .line 1713
    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result p7

    if-ne p7, v1, :cond_5

    .line 1714
    new-instance p7, Ljava/lang/StringBuilder;

    invoke-direct {p7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    .line 1716
    :cond_5
    new-instance p7, Ljava/lang/StringBuilder;

    invoke-direct {p7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD00F906"

    invoke-virtual {p7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1717
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(IIIIIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V
    .locals 4

    .line 1761
    sput-object p8, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1762
    invoke-direct {p0}, Lb/d;->j()V

    const/4 p8, 0x1

    .line 1763
    invoke-static {p1, p8}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p1

    .line 1764
    invoke-static {p2, p8}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p2

    .line 1765
    invoke-static {p3, p8}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p3

    .line 1766
    invoke-static {p4, p8}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p4

    .line 1767
    invoke-static {p5, p8}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p5

    const/4 v0, 0x2

    .line 1768
    invoke-static {p6, v0}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p6

    .line 1771
    invoke-static {p7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/16 v2, 0x8

    if-eqz v1, :cond_0

    const-string v0, "00"

    goto :goto_0

    .line 1774
    :cond_0
    invoke-virtual {p7}, Ljava/lang/String;->length()I

    move-result v1

    mul-int/lit8 v1, v1, 0x4

    .line 1775
    invoke-static {v1, p8}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object v1

    .line 1776
    invoke-virtual {p7}, Ljava/lang/String;->length()I

    move-result v3

    div-int/2addr v3, v0

    add-int/2addr v2, v3

    move-object v0, v1

    .line 1778
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "BD0087"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2, p8}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p8

    invoke-virtual {v1, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1779
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(IIIILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 1797
    sput-object p5, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1798
    invoke-direct {p0}, Lb/d;->j()V

    const/4 p5, 0x1

    .line 1799
    invoke-static {p1, p5}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p1

    .line 1800
    invoke-static {p2, p5}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p2

    .line 1801
    invoke-static {p3, p5}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p3

    .line 1802
    invoke-static {p4, p5}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p4

    .line 1803
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD008904"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1804
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(IIILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 1616
    invoke-direct {p0}, Lb/d;->j()V

    .line 1617
    sput-object p4, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const/4 p4, 0x1

    .line 1618
    invoke-static {p1, p4}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p1

    .line 1619
    invoke-static {p2, p4}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p2

    .line 1620
    invoke-static {p3, p4}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p3

    .line 1621
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD002103"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1622
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(IILandroid/rmapi/listener/RFID_Callbacklistener;)V
    .locals 7

    .line 2045
    invoke-direct {p0}, Lb/d;->g()V

    .line 2046
    sput-object p3, Lb/d;->y:Landroid/rmapi/listener/RFID_Callbacklistener;

    .line 2047
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    const-string p3, "0"

    const-string v0, "00"

    const-string v1, "000"

    const-string v2, "0000"

    const-string v3, "00000"

    const-string v4, "000000"

    const-string v5, "0000000"

    if-nez p1, :cond_0

    .line 2049
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 2069
    :pswitch_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 2066
    :pswitch_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 2063
    :pswitch_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 2060
    :pswitch_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 2057
    :pswitch_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 2054
    :pswitch_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 2051
    :pswitch_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2076
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "BD005C0500"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2077
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_0
    const/4 v6, 0x1

    if-ne p1, v6, :cond_1

    .line 2079
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    packed-switch p1, :pswitch_data_1

    goto :goto_1

    .line 2099
    :pswitch_7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 2096
    :pswitch_8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 2093
    :pswitch_9
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 2090
    :pswitch_a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 2087
    :pswitch_b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 2084
    :pswitch_c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 2081
    :pswitch_d
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2106
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "BD005C0501"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2107
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    goto :goto_2

    :cond_1
    const/4 p2, 0x2

    if-ne p1, p2, :cond_2

    const-string p1, "BD005C050300000000"

    .line 2110
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    :cond_2
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch
.end method

.method public a(IIZLandroid/rmapi/listener/CallbackListener;)V
    .locals 6

    .line 1873
    sput-object p4, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1874
    invoke-direct {p0}, Lb/d;->j()V

    .line 1875
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    .line 1876
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p4

    const-string v0, "0"

    const/4 v1, 0x3

    const/4 v2, 0x2

    const-string v3, "000"

    const/4 v4, 0x1

    const-string v5, "00"

    if-eq p4, v4, :cond_2

    if-eq p4, v2, :cond_1

    if-eq p4, v1, :cond_0

    goto :goto_0

    .line 1884
    :cond_0
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1881
    :cond_1
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1878
    :cond_2
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1887
    :goto_0
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    .line 1888
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p4

    if-eq p4, v4, :cond_5

    if-eq p4, v2, :cond_4

    if-eq p4, v1, :cond_3

    goto :goto_1

    .line 1896
    :cond_3
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 1893
    :cond_4
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 1890
    :cond_5
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_1
    if-eqz p3, :cond_6

    const-string v5, "01"

    .line 1906
    :cond_6
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "BD001605"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1907
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(ILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 1675
    sput-object p2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1676
    invoke-direct {p0}, Lb/d;->j()V

    .line 1677
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    .line 1678
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 1679
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "0"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1681
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD00E601"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1682
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(ILjava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V
    .locals 8

    .line 2251
    sput-object p5, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 2252
    invoke-direct {p0}, Lb/d;->j()V

    .line 2254
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "0"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p5, "."

    .line 2256
    invoke-virtual {p2, p5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p5

    const/4 v1, 0x0

    const-string v2, "00"

    const/4 v3, 0x3

    const-string v4, "000"

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz p5, :cond_6

    const-string p5, "\\."

    .line 2257
    invoke-virtual {p2, p5, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p2

    const/4 p5, 0x0

    .line 2258
    aget-object p5, p2, p5

    invoke-static {p5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p5

    .line 2259
    invoke-static {p5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p5

    .line 2260
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v6, :cond_0

    .line 2261
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    goto :goto_0

    .line 2262
    :cond_0
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v5, :cond_1

    .line 2263
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    goto :goto_0

    .line 2264
    :cond_1
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v3, :cond_2

    .line 2265
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    goto :goto_0

    :cond_2
    move-object p5, v1

    .line 2267
    :goto_0
    aget-object p2, p2, v6

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 2268
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    .line 2269
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v6, :cond_3

    .line 2270
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto/16 :goto_3

    .line 2271
    :cond_3
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v5, :cond_4

    .line 2272
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_3

    .line 2273
    :cond_4
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v3, :cond_5

    .line 2274
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_3

    :cond_5
    move-object p2, v1

    goto :goto_3

    .line 2277
    :cond_6
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 2278
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    .line 2279
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p5

    if-ne p5, v6, :cond_7

    .line 2280
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_1
    move-object p5, p2

    goto :goto_2

    .line 2281
    :cond_7
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p5

    if-ne p5, v5, :cond_8

    .line 2282
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 2283
    :cond_8
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p5

    if-ne p5, v3, :cond_9

    .line 2284
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_9
    move-object p5, v1

    :goto_2
    const-string p2, "0000"

    .line 2290
    :goto_3
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    .line 2291
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v6, :cond_a

    .line 2292
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 2293
    :cond_a
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v5, :cond_b

    .line 2294
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 2295
    :cond_b
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v3, :cond_c

    .line 2296
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2299
    :cond_c
    :goto_4
    invoke-static {p4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    if-ne p3, v6, :cond_d

    .line 2300
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_5

    .line 2302
    :cond_d
    invoke-static {p4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    .line 2305
    :goto_5
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD000608"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2306
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "HSURM_Multi_Set_Fre: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "ContentValues"

    invoke-static {p3, p2}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2307
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 p4, 0x18

    if-ne p2, p4, :cond_e

    .line 2308
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    goto :goto_6

    :cond_e
    const-string p1, "HSURM_Multi_Set_Fre: \u6570\u636e\u683c\u5f0f\u9519\u8bef"

    .line 2310
    invoke-static {p3, p1}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_6
    return-void
.end method

.method public a(Landroid/rmapi/listener/CallbackListener;)V
    .locals 0

    .line 1996
    invoke-direct {p0}, Lb/d;->j()V

    .line 1997
    sput-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string p1, "BD000B0102"

    .line 1999
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 3

    .line 121
    invoke-static {p1}, Lb/a;->a(Ljava/lang/String;)[B

    move-result-object p1

    .line 122
    array-length v0, p1

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [B

    .line 123
    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 124
    array-length v1, p1

    invoke-static {p1}, Lb/d;->g([B)B

    move-result p1

    aput-byte p1, v0, v1

    .line 126
    :try_start_0
    iget-object p1, p0, Lb/d;->b:Ljava/io/OutputStream;

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 127
    iget-object p1, p0, Lb/d;->b:Ljava/io/OutputStream;

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string p1, "\u4e32\u53e3\u53d1\u9001"

    .line 128
    :try_start_1
    invoke-static {v0}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 131
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public a(Ljava/lang/String;IIILandroid/rmapi/listener/CallbackListener;)V
    .locals 6

    .line 1554
    invoke-direct {p0}, Lb/d;->i()V

    .line 1555
    sput-object p5, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const/4 p5, 0x2

    const-string v0, "00"

    const-string v1, ""

    const/4 v2, 0x1

    if-nez p2, :cond_0

    move-object p2, v0

    goto :goto_0

    :cond_0
    if-ne p2, v2, :cond_1

    const-string p2, "10"

    goto :goto_0

    :cond_1
    if-ne p2, p5, :cond_2

    const-string p2, "20"

    goto :goto_0

    :cond_2
    const/4 v3, 0x3

    if-lt p2, v3, :cond_3

    .line 1564
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "3"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-int/2addr p2, v3

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_3
    move-object p2, v1

    :goto_0
    if-nez p3, :cond_4

    goto :goto_1

    :cond_4
    if-ne p3, v2, :cond_5

    const-string v0, "01"

    goto :goto_1

    :cond_5
    move-object v0, v1

    .line 1572
    :goto_1
    invoke-static {p4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    .line 1573
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p4

    if-ne p4, v2, :cond_6

    .line 1574
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1576
    :cond_6
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BD004107"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1577
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p4

    div-int/2addr p4, p5

    const/16 p5, 0xb

    if-ne p4, p5, :cond_8

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_8

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_8

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_7

    goto :goto_2

    .line 1581
    :cond_7
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void

    .line 1578
    :cond_8
    :goto_2
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const/4 p2, 0x0

    const-string p3, "\u9501\u5b9a\u89e3\u9501\u5931\u8d25"

    invoke-interface {p1, p2, p3}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;IIILandroid/rmapi/listener/Read_Callbacklistener;)V
    .locals 3

    .line 2474
    sput-object p5, Lb/d;->z:Landroid/rmapi/listener/Read_Callbacklistener;

    .line 2475
    invoke-direct {p0}, Lb/d;->h()V

    .line 2476
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    .line 2477
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    .line 2478
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p5

    const-string v0, "0"

    const/4 v1, 0x1

    if-ne p5, v1, :cond_0

    .line 2479
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2481
    :cond_0
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p5

    :goto_0
    const/4 v2, 0x4

    if-ge p5, v2, :cond_1

    .line 2482
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    .line 2484
    :cond_1
    invoke-static {p4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p4

    .line 2485
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p5

    if-ne p5, v1, :cond_2

    .line 2486
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 2489
    :cond_2
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD005E0900"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2490
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;IIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V
    .locals 5

    .line 2597
    invoke-direct {p0}, Lb/d;->k()V

    .line 2599
    sput-object p6, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 2600
    invoke-static {p5}, Lb/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    .line 2601
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p6

    div-int/lit8 p6, p6, 0x2

    add-int/lit8 p6, p6, 0x9

    .line 2602
    invoke-static {p6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "0"

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 2603
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 2605
    :cond_0
    invoke-static {p6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 2607
    :goto_0
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    .line 2608
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v3, v2, :cond_1

    .line 2609
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2611
    :cond_1
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    .line 2612
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v3

    :goto_1
    const/4 v4, 0x4

    if-ge v3, v4, :cond_2

    .line 2613
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2615
    :cond_2
    invoke-static {p4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p4

    .line 2616
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v3, v2, :cond_3

    .line 2617
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 2619
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BD005F"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "00"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    add-int/lit8 p2, p6, 0x4

    .line 2620
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    div-int/lit8 p3, p3, 0x2

    if-eq p2, p3, :cond_4

    .line 2621
    sget-object p2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const/4 p3, 0x0

    const-string p4, "\u5199\u5165\u53c2\u6570\u4f20\u5165\u9519\u8bef"

    invoke-interface {p2, p3, p4}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    .line 2622
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "HSURM_WRITEISO_TAG: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "len+4="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "WriteComd.length() = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ContentValues"

    invoke-static {p2, p1}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 2624
    :cond_4
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method public a(Ljava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 2649
    invoke-direct {p0}, Lb/d;->i()V

    .line 2650
    sput-object p4, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 2651
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "0"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2652
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 2653
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD006006"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2654
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    const/16 p3, 0xa

    if-eq p2, p3, :cond_0

    .line 2655
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const/4 p2, 0x0

    const-string p3, "\u9501\u5b9a\u89e3\u9501\u5931\u8d25"

    invoke-interface {p1, p2, p3}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    return-void

    .line 2658
    :cond_0
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;ILandroid/rmapi/listener/CallbackListener;)V
    .locals 5

    .line 2340
    invoke-direct {p0}, Lb/d;->j()V

    const/4 v0, 0x1

    .line 2341
    iput-boolean v0, p0, Lb/d;->k:Z

    .line 2342
    sput-object p3, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 2343
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    div-int/lit8 p3, p3, 0x2

    mul-int/lit8 p3, p3, 0x8

    .line 2345
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "0"

    if-ne v1, v0, :cond_0

    .line 2346
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 2348
    :cond_0
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    .line 2350
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    .line 2351
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v0, :cond_1

    .line 2352
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2354
    :cond_1
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    .line 2355
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v0, :cond_2

    .line 2356
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_2
    const-string v0, "00"

    const-string v2, "BD006B"

    if-nez p3, :cond_3

    .line 2359
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2360
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    goto :goto_1

    .line 2362
    :cond_3
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2363
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public a(Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 2667
    invoke-direct {p0}, Lb/d;->i()V

    .line 2668
    sput-object p2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 2669
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD006104"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2670
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    const/16 v0, 0x8

    if-eq p2, v0, :cond_0

    .line 2671
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const/4 p2, 0x0

    const-string v0, "\u706d\u6d3b\u5931\u8d25"

    invoke-interface {p1, p2, v0}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    return-void

    .line 2674
    :cond_0
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V
    .locals 2

    const-string v0, ""

    const-string v1, "HSURM_Down_LoadFw"

    .line 1638
    invoke-static {v0, v1}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 1639
    iput-boolean v1, p0, Lb/d;->v:Z

    .line 1640
    sput-object p3, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1641
    new-instance p3, La/f$b;

    invoke-direct {p3}, La/f$b;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p3, v1}, La/f$b;->a(Landroid/content/Context;)La/f$b;

    move-result-object p3

    invoke-virtual {p3, p1}, La/f$b;->b(Ljava/lang/String;)La/f$b;

    move-result-object p1

    invoke-virtual {p1, p2}, La/f$b;->c(Ljava/lang/String;)La/f$b;

    move-result-object p1

    invoke-virtual {p1, v0}, La/f$b;->a(Ljava/lang/String;)La/f$b;

    move-result-object p1

    new-instance p2, Lb/d$a;

    invoke-direct {p2, p0}, Lb/d$a;-><init>(Lb/d;)V

    invoke-virtual {p1, p2}, La/f$b;->a(La/g;)La/f$b;

    move-result-object p1

    .line 1664
    invoke-virtual {p1}, La/f$b;->a()La/f;

    move-result-object p1

    iput-object p1, p0, Lb/d;->w:La/f;

    .line 1665
    invoke-virtual {p1}, La/f;->b()V

    return-void
.end method

.method public a([B)V
    .locals 3

    .line 141
    array-length v0, p1

    new-array v0, v0, [B

    .line 142
    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 144
    :try_start_0
    iget-object p1, p0, Lb/d;->b:Ljava/io/OutputStream;

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 145
    iget-object p1, p0, Lb/d;->b:Ljava/io/OutputStream;

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string p1, "\u4e32\u53e3\u53d1\u9001"

    .line 146
    :try_start_1
    invoke-static {v0}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 149
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public a([IIILandroid/rmapi/listener/CallbackListener;)V
    .locals 16

    move-object/from16 v0, p1

    move/from16 v1, p2

    .line 2383
    invoke-direct/range {p0 .. p0}, Lb/d;->j()V

    .line 2384
    sput-object p4, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    mul-int/lit8 v2, v1, 0x4

    const/4 v3, 0x2

    add-int/2addr v2, v3

    .line 2385
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    .line 2386
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const-string v5, "0"

    const/4 v6, 0x1

    if-ne v4, v6, :cond_0

    .line 2387
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2390
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "HSURM_SETFREQUENCY_POINT: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v8, "ContentValues"

    invoke-static {v8, v4}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x0

    const-string v9, ""

    :goto_0
    if-ge v4, v1, :cond_8

    .line 2392
    aget v10, v0, v4

    div-int/lit16 v10, v10, 0x3e8

    .line 2393
    aget v11, v0, v4

    rem-int/lit16 v11, v11, 0x3e8

    .line 2394
    invoke-static {v10}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v10

    .line 2395
    invoke-static {v11}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v11

    .line 2396
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    const/4 v13, 0x3

    const-string v14, "00"

    const-string v15, "000"

    if-eq v12, v6, :cond_3

    if-eq v12, v3, :cond_2

    if-eq v12, v13, :cond_1

    goto :goto_1

    .line 2404
    :cond_1
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_1

    .line 2401
    :cond_2
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_1

    .line 2398
    :cond_3
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2407
    :goto_1
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    if-eq v12, v6, :cond_6

    if-eq v12, v3, :cond_5

    if-eq v12, v13, :cond_4

    goto :goto_2

    .line 2415
    :cond_4
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    .line 2412
    :cond_5
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    .line 2409
    :cond_6
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 2418
    :goto_2
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    if-nez v4, :cond_7

    move-object v9, v10

    goto :goto_3

    .line 2422
    :cond_7
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 2424
    :cond_8
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 2425
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v6, :cond_9

    .line 2426
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2427
    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2428
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    .line 2429
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v3, v6, :cond_a

    .line 2430
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2432
    :cond_a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "BD001B"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p0

    .line 2433
    invoke-virtual {v1, v0}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .locals 1

    .line 1433
    invoke-direct {p0}, Lb/d;->j()V

    .line 1434
    invoke-direct {p0}, Lb/d;->h()V

    .line 1435
    invoke-direct {p0}, Lb/d;->k()V

    .line 1436
    invoke-direct {p0}, Lb/d;->i()V

    .line 1437
    invoke-direct {p0}, Lb/d;->g()V

    .line 1438
    iget-object v0, p0, Lb/d;->o:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x1

    .line 1439
    iput v0, p0, Lb/d;->n:I

    .line 1440
    iput v0, p0, Lb/d;->h:I

    const-string v0, "BD003D00"

    .line 1442
    invoke-virtual {p0, v0}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b(IILandroid/rmapi/listener/RFID_Callbacklistener;)V
    .locals 0

    .line 1390
    invoke-direct {p0}, Lb/d;->g()V

    .line 1391
    sput-object p3, Lb/d;->y:Landroid/rmapi/listener/RFID_Callbacklistener;

    .line 1392
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    if-nez p1, :cond_0

    .line 1394
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 1414
    :pswitch_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "0"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 1411
    :pswitch_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "00"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 1408
    :pswitch_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "000"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 1405
    :pswitch_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "0000"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 1402
    :pswitch_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "00000"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 1399
    :pswitch_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "000000"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 1396
    :pswitch_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "0000000"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1421
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "BD003C0500"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1422
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const/4 p2, 0x1

    if-ne p1, p2, :cond_1

    const-string p1, "BD003C050300000000"

    .line 1425
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public b(ILandroid/rmapi/listener/CallbackListener;)V
    .locals 3

    .line 2199
    invoke-direct {p0}, Lb/d;->j()V

    .line 2200
    sput-object p2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 2201
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0x9

    if-le p1, v0, :cond_1

    const/16 v0, 0x22

    if-ge p1, v0, :cond_1

    .line 2203
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x1

    const-string v1, "00"

    const-string v2, "BD000402"

    if-ne p1, v0, :cond_0

    .line 2204
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "0"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2205
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2206
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 2207
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 2208
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2209
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 2212
    :cond_1
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const/4 p2, 0x0

    const-string v0, "\u8bbe\u7f6e\u529f\u7387\u8d85\u51fa\u8303\u56f4\u503c"

    invoke-interface {p1, p2, v0}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public b(Landroid/rmapi/listener/CallbackListener;)V
    .locals 0

    .line 2372
    invoke-direct {p0}, Lb/d;->j()V

    .line 2373
    sput-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string p1, "BD001C00"

    .line 2375
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/String;IIILandroid/rmapi/listener/Read_Callbacklistener;)V
    .locals 3

    .line 1481
    sput-object p5, Lb/d;->z:Landroid/rmapi/listener/Read_Callbacklistener;

    .line 1482
    invoke-direct {p0}, Lb/d;->h()V

    .line 1483
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    const/4 p5, 0x1

    if-nez p2, :cond_0

    const-string p2, "00"

    goto :goto_0

    :cond_0
    if-ne p2, p5, :cond_1

    const-string p2, "10"

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-ne p2, v0, :cond_2

    const-string p2, "20"

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    if-lt p2, v0, :cond_3

    .line 1492
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "3"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-int/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_3
    const-string p2, ""

    .line 1494
    :goto_0
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    :goto_1
    const/4 v1, 0x4

    const-string v2, "0"

    if-ge v0, v1, :cond_4

    .line 1495
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1497
    :cond_4
    invoke-static {p4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p4

    .line 1498
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    if-ne v0, p5, :cond_5

    .line 1499
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 1502
    :cond_5
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD003E0900"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1503
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/String;IIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V
    .locals 8

    .line 1512
    invoke-direct {p0}, Lb/d;->k()V

    .line 1514
    sput-object p6, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1515
    invoke-static {p5}, Lb/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    .line 1516
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p6

    const/4 v0, 0x2

    div-int/2addr p6, v0

    add-int/lit8 p6, p6, 0x9

    .line 1517
    invoke-static {p6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "0"

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    .line 1518
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 1520
    :cond_0
    invoke-static {p6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    :goto_0
    const-string v4, "00"

    if-nez p2, :cond_1

    move-object p2, v4

    goto :goto_1

    :cond_1
    if-ne p2, v3, :cond_2

    const-string p2, "10"

    goto :goto_1

    :cond_2
    if-ne p2, v0, :cond_3

    const-string p2, "20"

    goto :goto_1

    :cond_3
    const/4 v5, 0x3

    if-lt p2, v5, :cond_4

    .line 1530
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "3"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-int/2addr p2, v5

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_4
    const-string p2, ""

    .line 1532
    :goto_1
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    .line 1533
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v5

    :goto_2
    const/4 v6, 0x4

    if-ge v5, v6, :cond_5

    .line 1534
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 1536
    :cond_5
    invoke-static {p4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p4

    .line 1537
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v5

    if-ne v5, v3, :cond_6

    .line 1538
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 1540
    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "BD003F"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    add-int/lit8 p2, p6, 0x4

    .line 1541
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    div-int/2addr p3, v0

    if-eq p2, p3, :cond_7

    .line 1542
    sget-object p2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const/4 p3, 0x0

    const-string p4, "\u5199\u5165\u53c2\u6570\u4f20\u5165\u9519\u8bef"

    invoke-interface {p2, p3, p4}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    .line 1543
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "HSURM_WRITEISO_TAG: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "len+4="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "WriteComd.length() = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ContentValues"

    invoke-static {p2, p1}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 1545
    :cond_7
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public b(Ljava/lang/String;ILandroid/rmapi/listener/CallbackListener;)V
    .locals 5

    .line 1449
    invoke-direct {p0}, Lb/d;->j()V

    const/4 v0, 0x1

    .line 1450
    iput-boolean v0, p0, Lb/d;->k:Z

    .line 1451
    sput-object p3, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1452
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    div-int/lit8 p3, p3, 0x2

    mul-int/lit8 p3, p3, 0x8

    .line 1454
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "0"

    if-ne v1, v0, :cond_0

    .line 1455
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 1457
    :cond_0
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    .line 1459
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    .line 1460
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v0, :cond_1

    .line 1461
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1463
    :cond_1
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    .line 1464
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v0, :cond_2

    .line 1465
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_2
    const-string v0, "00"

    const-string v2, "BD004B"

    if-nez p3, :cond_3

    .line 1468
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1469
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    goto :goto_1

    .line 1471
    :cond_3
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1472
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public b(Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 1588
    invoke-direct {p0}, Lb/d;->i()V

    .line 1589
    sget-object p2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    sput-object p2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1590
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD004204"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1591
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    const/16 v0, 0x8

    if-eq p2, v0, :cond_0

    .line 1592
    sget-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const/4 p2, 0x0

    const-string v0, "\u706d\u6d3b\u5931\u8d25"

    invoke-interface {p1, p2, v0}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    return-void

    .line 1595
    :cond_0
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b(I)Z
    .locals 1

    .line 97
    iget-boolean v0, p0, Lb/d;->g:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 100
    :cond_0
    iput p1, p0, Lb/d;->f:I

    const/4 p1, 0x1

    return p1
.end method

.method public b(Ljava/lang/String;)Z
    .locals 1

    .line 106
    iget-boolean v0, p0, Lb/d;->g:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 109
    :cond_0
    iput-object p1, p0, Lb/d;->e:Ljava/lang/String;

    const/4 p1, 0x1

    return p1
.end method

.method public c()V
    .locals 2

    .line 67
    iget-object v0, p0, Lb/d;->d:Lb/d$b;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 68
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 69
    iput-object v1, p0, Lb/d;->d:Lb/d$b;

    .line 71
    :cond_0
    iget-object v0, p0, Lb/d;->c:Ljava/io/InputStream;

    if-eqz v0, :cond_1

    .line 73
    :try_start_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 75
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 78
    :cond_1
    :goto_0
    iget-object v0, p0, Lb/d;->b:Ljava/io/OutputStream;

    if-eqz v0, :cond_2

    .line 80
    :try_start_1
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 82
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 85
    :cond_2
    :goto_1
    iget-object v0, p0, Lb/d;->a:Landroid/serialport/SerialPort;

    if-eqz v0, :cond_3

    .line 86
    invoke-virtual {v0}, Landroid/serialport/SerialPort;->close()V

    .line 87
    iput-object v1, p0, Lb/d;->a:Landroid/serialport/SerialPort;

    :cond_3
    const/4 v0, 0x0

    .line 93
    iput-boolean v0, p0, Lb/d;->g:Z

    return-void
.end method

.method public c(ILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 1811
    sput-object p2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1812
    invoke-direct {p0}, Lb/d;->j()V

    const/4 p2, 0x1

    .line 1813
    invoke-static {p1, p2}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p1

    .line 1814
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD008A01"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1815
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public c(Landroid/rmapi/listener/CallbackListener;)V
    .locals 0

    .line 1917
    sput-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1918
    invoke-direct {p0}, Lb/d;->j()V

    const-string p1, "BD001700"

    .line 1920
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public callback(ZLjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public d()V
    .locals 4

    .line 54
    new-instance v0, Landroid/serialport/SerialPort;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lb/d;->e:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lb/d;->f:I

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Landroid/serialport/SerialPort;-><init>(Ljava/io/File;II)V

    iput-object v0, p0, Lb/d;->a:Landroid/serialport/SerialPort;

    .line 55
    invoke-virtual {v0}, Landroid/serialport/SerialPort;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    iput-object v0, p0, Lb/d;->b:Ljava/io/OutputStream;

    .line 56
    iget-object v0, p0, Lb/d;->a:Landroid/serialport/SerialPort;

    invoke-virtual {v0}, Landroid/serialport/SerialPort;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lb/d;->c:Ljava/io/InputStream;

    .line 61
    new-instance v0, Lb/d$b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lb/d$b;-><init>(Lb/d;Lb/c;)V

    iput-object v0, p0, Lb/d;->d:Lb/d$b;

    .line 62
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x1

    .line 63
    iput-boolean v0, p0, Lb/d;->g:Z

    return-void
.end method

.method public d(ILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 1786
    sput-object p2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1787
    invoke-direct {p0}, Lb/d;->j()V

    const/4 p2, 0x1

    .line 1788
    invoke-static {p1, p2}, Lb/a;->a(II)Ljava/lang/String;

    move-result-object p1

    .line 1789
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD008801"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1790
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public d(Landroid/rmapi/listener/CallbackListener;)V
    .locals 0

    .line 1823
    sput-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1824
    invoke-direct {p0}, Lb/d;->j()V

    const-string p1, "BD000100"

    .line 1826
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public e(ILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 1736
    sput-object p2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1737
    invoke-direct {p0}, Lb/d;->j()V

    .line 1738
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    .line 1739
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 1740
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "0"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1742
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD001D01"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1743
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public e(Landroid/rmapi/listener/CallbackListener;)V
    .locals 0

    .line 2221
    invoke-direct {p0}, Lb/d;->j()V

    .line 2222
    sput-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string p1, "BD000500"

    .line 2224
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public f(ILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 1983
    sput-object p2, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1984
    invoke-direct {p0}, Lb/d;->j()V

    .line 1985
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    .line 1986
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "0"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1987
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BD000B0201"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1988
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public f(Landroid/rmapi/listener/CallbackListener;)V
    .locals 0

    .line 2325
    sput-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 2326
    invoke-direct {p0}, Lb/d;->j()V

    const-string p1, "BD000700"

    .line 2328
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public g(Landroid/rmapi/listener/CallbackListener;)V
    .locals 0

    .line 1725
    sput-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1726
    invoke-direct {p0}, Lb/d;->j()V

    const-string p1, "BD00FA00"

    .line 1728
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public h(Landroid/rmapi/listener/CallbackListener;)V
    .locals 0

    .line 2704
    invoke-direct {p0}, Lb/d;->j()V

    .line 2705
    sput-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string p1, "BD001400"

    .line 2707
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public i(Landroid/rmapi/listener/CallbackListener;)V
    .locals 0

    .line 1626
    invoke-direct {p0}, Lb/d;->j()V

    .line 1627
    sput-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    const-string p1, "BD002200"

    .line 1629
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public j(Landroid/rmapi/listener/CallbackListener;)V
    .locals 0

    .line 1751
    sput-object p1, Lb/d;->x:Landroid/rmapi/listener/CallbackListener;

    .line 1752
    invoke-direct {p0}, Lb/d;->j()V

    const-string p1, "BD001F00"

    .line 1754
    invoke-virtual {p0, p1}, Lb/d;->a(Ljava/lang/String;)V

    return-void
.end method

.method public rfid_Callback(ZLjava/lang/String;)V
    .locals 0

    return-void
.end method
