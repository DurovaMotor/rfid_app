.class public Lcom/uhf/setting/PoweFrequencyFragment;
.super Lcom/uhf/event/BaseFragment;
.source "PoweFrequencyFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private Et_num:Landroid/widget/EditText;

.field private Et_sleep_time:Landroid/widget/EditText;

.field private Et_tag_num:Landroid/widget/EditText;

.field private Et_times:Landroid/widget/EditText;

.field private Et_work_time:Landroid/widget/EditText;

.field private ad:Landroid/app/AlertDialog;

.field private area_frequency:Landroid/widget/Spinner;

.field private cn_840:[I

.field private cn_920:[I

.field private cn_920_210:[I

.field private eu:[I

.field private getFrqRange:[I

.field private hSet:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private iDataCustomGroupReadMode:Landroid/widget/Spinner;

.field private ifJ06:Z

.field private invMode:Landroid/widget/Spinner;

.field private inventory_time:Landroid/widget/EditText;

.field private mkv:Lcom/tencent/mmkv/MMKV;

.field private powerGet:Landroid/widget/Spinner;

.field private powerReadGet:Landroid/widget/Spinner;

.field private powerWriteGet:Landroid/widget/Spinner;

.field private poweroff_save:Landroid/widget/CheckBox;

.field private protocolType:Landroid/widget/Spinner;

.field private save_inv_mode:Landroid/widget/CheckBox;

.field private sesionMode:Landroid/widget/Spinner;

.field private showNeedList:Landroid/widget/TextView;

.field private showtemp:Landroid/widget/EditText;

.field private sleep_time:Landroid/widget/EditText;

.field private sp_encode:Landroid/widget/Spinner;

.field private sp_fastid:Landroid/widget/Spinner;

.field private sp_target:Landroid/widget/Spinner;

.field private sp_tid_filter:Landroid/widget/Spinner;

.field private stop_time:Landroid/widget/EditText;

.field private temp:Landroid/widget/LinearLayout;

.field private us:[I

.field private us_210:[I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 53
    invoke-direct {p0}, Lcom/uhf/event/BaseFragment;-><init>()V

    const/16 v0, 0x10

    new-array v1, v0, [I

    .line 71
    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->cn_920:[I

    new-array v0, v0, [I

    .line 72
    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->cn_840:[I

    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 73
    fill-array-data v0, :array_2

    iput-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->eu:[I

    const/16 v0, 0x32

    new-array v0, v0, [I

    .line 74
    fill-array-data v0, :array_3

    iput-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->us:[I

    const/16 v0, 0x12

    new-array v0, v0, [I

    .line 78
    fill-array-data v0, :array_4

    iput-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->cn_920_210:[I

    const/16 v0, 0x33

    new-array v0, v0, [I

    .line 79
    fill-array-data v0, :array_5

    iput-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->us_210:[I

    .line 949
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->hSet:Ljava/util/HashSet;

    const/4 v0, 0x0

    .line 952
    iput-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->getFrqRange:[I

    return-void

    nop

    :array_0
    .array-data 4
        0xe1307
        0xe0e25
        0xe19dd
        0xe0d2b
        0xe1113
        0xe0f1f
        0xe18e3
        0xe1401
        0xe15f5
        0xe1ad7
        0xe120d
        0xe16ef
        0xe0c31
        0xe1019
        0xe17e9
        0xe14fb
    .end array-data

    :array_1
    .array-data 4
        0xcda87
        0xcd5a5
        0xce15d
        0xcd4ab
        0xcd893
        0xcd69f
        0xce063
        0xcdb81
        0xcdd75
        0xce257
        0xcd98d
        0xcde6f
        0xcd3b1
        0xcd799
        0xcdf69
        0xcdc7b
    .end array-data

    :array_2
    .array-data 4
        0xd3cac
        0xd37fc
        0xd35a4
        0xd3a54
    .end array-data

    :array_3
    .array-data 4
        0xdf926
        0xe2612
        0xdc65e
        0xdf732
        0xdc852
        0xe241e
        0xde59e
        0xe147e
        0xdd5fe
        0xe222a
        0xdcc3a
        0xe0aba
        0xe06d2
        0xddfc2
        0xe04de
        0xe00f6
        0xdd022
        0xdce2e
        0xe1e42
        0xe1096
        0xdf53e
        0xdf156
        0xe128a
        0xde792
        0xde986
        0xdca46
        0xdddce
        0xdd216
        0xdeb7a
        0xdd40a
        0xdff02
        0xdf34a
        0xdd7f2
        0xe02ea
        0xdfb1a
        0xde3aa
        0xdd9e6
        0xe1c4e
        0xde1b6
        0xe08c6
        0xdfd0e
        0xdef62
        0xe1866
        0xddbda
        0xe2036
        0xded6e
        0xe1a5a
        0xe0ea2
        0xe0cae
        0xe1672
    .end array-data

    :array_4
    .array-data 4
        0xe0a3d
        0xe0b37
        0xe0c31
        0xe0d2b
        0xe0e25
        0xe0f1f
        0xe1019
        0xe1113
        0xe120d
        0xe1307
        0xe1401
        0xe16ef
        0xe17e9
        0xe18e3
        0xe19dd
        0xe1ad7
        0xe1bd1
        0xe1ccb
    .end array-data

    :array_5
    .array-data 4
        0xdc46a
        0xdc65e
        0xdc852
        0xdca46
        0xdcc3a
        0xdce2e
        0xdd022
        0xdd216
        0xdd40a
        0xdd5fe
        0xdd7f2
        0xdd9e6
        0xddbda
        0xdddce
        0xddfc2
        0xde1b6
        0xde3aa
        0xde59e
        0xde792
        0xde986
        0xdeb7a
        0xded6e
        0xdef62
        0xdf156
        0xdf34a
        0xdf53e
        0xdf732
        0xdf926
        0xdfb1a
        0xdfd0e
        0xdff02
        0xe00f6
        0xe02ea
        0xe04de
        0xe06d2
        0xe08c6
        0xe0aba
        0xe0cae
        0xe0ea2
        0xe1096
        0xe128a
        0xe147e
        0xe1672
        0xe1866
        0xe1a5a
        0xe1c4e
        0xe1e42
        0xe2036
        0xe222a
        0xe241e
        0xe2612
    .end array-data
.end method

.method static synthetic access$000(Lcom/uhf/setting/PoweFrequencyFragment;)Ljava/util/HashSet;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->hSet:Ljava/util/HashSet;

    return-object p0
.end method

.method static synthetic access$100(Lcom/uhf/setting/PoweFrequencyFragment;)[I
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->getFrqRange:[I

    return-object p0
.end method

.method static synthetic access$200(Lcom/uhf/setting/PoweFrequencyFragment;I)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult_New(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/uhf/setting/PoweFrequencyFragment;)Landroid/app/AlertDialog;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->ad:Landroid/app/AlertDialog;

    return-object p0
.end method

.method private getAreaFrequency()Z
    .locals 6

    .line 402
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->frequencyModeGetNotFixedFreq()I

    move-result v0

    .line 403
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "area_fq = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return v1

    .line 406
    :cond_0
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->if7100Module:Z

    if-nez v2, :cond_1

    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    if-nez v2, :cond_1

    .line 407
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    .line 408
    :cond_1
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->if7100Module:Z

    const/4 v4, 0x3

    const/4 v5, 0x2

    if-eqz v2, :cond_5

    if-eq v0, v3, :cond_4

    if-eq v0, v5, :cond_3

    if-eq v0, v4, :cond_2

    return v1

    .line 417
    :cond_2
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {v0, v5}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    .line 414
    :cond_3
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    .line 411
    :cond_4
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    .line 422
    :cond_5
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    if-eqz v2, :cond_a

    if-nez v0, :cond_6

    .line 424
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    :cond_6
    if-ne v0, v3, :cond_7

    .line 426
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    :cond_7
    if-ne v0, v5, :cond_8

    .line 428
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {v0, v5}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    :cond_8
    if-ne v0, v4, :cond_9

    .line 430
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {v0, v4}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    :cond_9
    return v1

    :cond_a
    if-eq v0, v3, :cond_d

    if-eq v0, v4, :cond_c

    const/4 v2, 0x5

    if-eq v0, v2, :cond_b

    return v1

    .line 445
    :cond_b
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {v0, v5}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    .line 441
    :cond_c
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    .line 438
    :cond_d
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    :goto_0
    return v3
.end method

.method private getEncode()V
    .locals 2

    .line 839
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->getGen2Decode()I

    move-result v0

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    .line 841
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->sp_encode:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 843
    invoke-direct {p0, v0}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    :goto_0
    return-void
.end method

.method private getReadPower()Z
    .locals 5

    .line 880
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->getReadWritePower()[I

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 884
    :cond_0
    aget v0, v0, v1

    if-ltz v0, :cond_7

    const/16 v2, 0x21

    if-le v0, v2, :cond_1

    goto :goto_0

    .line 888
    :cond_1
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    const-string v3, "power = "

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    const/16 v2, 0xa

    if-lt v0, v2, :cond_3

    .line 890
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerReadGet:Landroid/widget/Spinner;

    add-int/lit8 v2, v0, -0xa

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 891
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    return v4

    .line 894
    :cond_2
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    if-eqz v2, :cond_4

    const/4 v2, 0x5

    if-lt v0, v2, :cond_3

    .line 896
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerReadGet:Landroid/widget/Spinner;

    add-int/lit8 v2, v0, -0x5

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 897
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    return v4

    :cond_3
    return v1

    .line 900
    :cond_4
    iget-boolean v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->ifJ06:Z

    if-eqz v1, :cond_5

    .line 901
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerReadGet:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    return v4

    :cond_5
    const/16 v1, 0x19

    if-le v0, v1, :cond_6

    move v0, v1

    .line 906
    :cond_6
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerReadGet:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    return v4

    :cond_7
    :goto_0
    return v1
.end method

.method private getTarget()V
    .locals 2

    .line 830
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->getGen2Target()I

    move-result v0

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    .line 832
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->sp_target:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 834
    invoke-direct {p0, v0}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    :goto_0
    return-void
.end method

.method private getWritePower()Z
    .locals 5

    .line 913
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->getReadWritePower()[I

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x1

    .line 917
    aget v0, v0, v2

    if-ltz v0, :cond_7

    const/16 v3, 0x21

    if-le v0, v3, :cond_1

    goto :goto_0

    .line 921
    :cond_1
    sget-boolean v3, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    const-string v4, "power = "

    if-eqz v3, :cond_2

    const/16 v3, 0xa

    if-lt v0, v3, :cond_3

    .line 923
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerWriteGet:Landroid/widget/Spinner;

    add-int/lit8 v3, v0, -0xa

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 924
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    return v2

    .line 927
    :cond_2
    sget-boolean v3, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    if-eqz v3, :cond_4

    const/4 v3, 0x5

    if-lt v0, v3, :cond_3

    .line 929
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerWriteGet:Landroid/widget/Spinner;

    add-int/lit8 v3, v0, -0x5

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setSelection(I)V

    .line 930
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    return v2

    :cond_3
    return v1

    .line 933
    :cond_4
    iget-boolean v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->ifJ06:Z

    if-eqz v1, :cond_5

    .line 934
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerWriteGet:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    return v2

    :cond_5
    const/16 v1, 0x19

    if-le v0, v1, :cond_6

    move v0, v1

    .line 939
    :cond_6
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerWriteGet:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    return v2

    :cond_7
    :goto_0
    return v1
.end method

.method private getiDataCustomGroupReadMode()V
    .locals 2

    .line 815
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->getGroupReadMode()I

    move-result v0

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    .line 817
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->iDataCustomGroupReadMode:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    const/4 v0, 0x1

    .line 818
    invoke-direct {p0, v0}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 820
    invoke-direct {p0, v0}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    :goto_0
    return-void
.end method

.method private initPower()Z
    .locals 5

    .line 323
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->powerGet()I

    move-result v0

    .line 324
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    const/4 v1, 0x0

    if-ltz v0, :cond_6

    const/16 v2, 0x21

    if-le v0, v2, :cond_0

    goto :goto_0

    .line 328
    :cond_0
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    const-string v3, "power = "

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    const/16 v2, 0xa

    if-lt v0, v2, :cond_2

    .line 330
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    add-int/lit8 v2, v0, -0xa

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 331
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    return v4

    .line 335
    :cond_1
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    if-eqz v2, :cond_3

    const/4 v2, 0x5

    if-lt v0, v2, :cond_2

    .line 337
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    add-int/lit8 v2, v0, -0x5

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 338
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    return v4

    :cond_2
    return v1

    .line 341
    :cond_3
    iget-boolean v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->ifJ06:Z

    if-eqz v1, :cond_4

    .line 342
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    return v4

    :cond_4
    const/16 v1, 0x19

    if-le v0, v1, :cond_5

    move v0, v1

    .line 347
    :cond_5
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    return v4

    :cond_6
    :goto_0
    return v1
.end method

.method private initPower1()Z
    .locals 7

    .line 356
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->powerGet()I

    move-result v0

    .line 357
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    const/4 v1, 0x0

    if-ltz v0, :cond_9

    const/16 v2, 0x21

    if-le v0, v2, :cond_0

    goto/16 :goto_1

    .line 361
    :cond_0
    sget-boolean v3, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    const-string v4, "power = "

    const/4 v5, 0x1

    if-eqz v3, :cond_1

    const/16 v2, 0xa

    if-lt v0, v2, :cond_5

    .line 363
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    add-int/lit8 v2, v0, -0xa

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 364
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    return v5

    .line 368
    :cond_1
    sget-boolean v3, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    if-eqz v3, :cond_6

    .line 369
    sget-boolean v3, Lcom/uhf/uhfdemo/MyApp;->powerChange:Z

    const/4 v6, 0x5

    if-nez v3, :cond_3

    if-lt v0, v6, :cond_5

    if-ne v0, v2, :cond_2

    .line 372
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    sget v2, Lcom/uhf/uhfdemo/MyApp;->MaxPower:I

    sub-int/2addr v2, v6

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    .line 374
    :cond_2
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    add-int/lit8 v2, v0, -0x8

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 375
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    return v5

    :cond_3
    if-ne v0, v6, :cond_4

    .line 380
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v1

    const-string v2, "setPower"

    invoke-virtual {v1, v2}, Lcom/tencent/mmkv/MMKV;->decodeInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    return v5

    :cond_4
    if-le v0, v6, :cond_5

    .line 383
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    return v5

    :cond_5
    return v1

    .line 387
    :cond_6
    iget-boolean v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->ifJ06:Z

    if-eqz v1, :cond_7

    .line 388
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    return v5

    :cond_7
    const/16 v1, 0x19

    if-le v0, v1, :cond_8

    move v0, v1

    .line 393
    :cond_8
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    return v5

    :cond_9
    :goto_1
    return v1
.end method

.method private initView(Landroid/view/View;)V
    .locals 3

    const v0, 0x7f090087

    .line 312
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090025

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->Et_times:Landroid/widget/EditText;

    .line 313
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f09001d

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->Et_num:Landroid/widget/EditText;

    .line 314
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090027

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->Et_work_time:Landroid/widget/EditText;

    .line 315
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090023

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->Et_sleep_time:Landroid/widget/EditText;

    .line 316
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090024

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->Et_tag_num:Landroid/widget/EditText;

    .line 317
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f09000b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private selectFrq()V
    .locals 6

    const/4 v0, 0x0

    .line 957
    iput-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->getFrqRange:[I

    .line 958
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->frequencyModeGetNotFixedFreq()I

    move-result v0

    .line 959
    sget-boolean v1, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_4

    if-eqz v0, :cond_3

    if-eq v0, v4, :cond_2

    if-eq v0, v3, :cond_1

    if-eq v0, v2, :cond_0

    goto :goto_1

    .line 971
    :cond_0
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->us:[I

    iput-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->getFrqRange:[I

    goto :goto_1

    .line 968
    :cond_1
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->eu:[I

    iput-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->getFrqRange:[I

    goto :goto_1

    .line 965
    :cond_2
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->cn_920:[I

    iput-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->getFrqRange:[I

    goto :goto_1

    .line 962
    :cond_3
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->cn_840:[I

    iput-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->getFrqRange:[I

    goto :goto_1

    :cond_4
    if-ne v0, v4, :cond_5

    .line 979
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->cn_920_210:[I

    goto :goto_0

    :cond_5
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->us_210:[I

    :goto_0
    iput-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->getFrqRange:[I

    .line 981
    :goto_1
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->getFrqRange:[I

    if-eqz v1, :cond_7

    .line 982
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->hSet:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 983
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->ad:Landroid/app/AlertDialog;

    const v4, 0x7f0f0095

    .line 984
    invoke-virtual {v1, v4}, Landroid/app/AlertDialog;->setTitle(I)V

    .line 985
    new-instance v1, Landroid/widget/GridView;

    invoke-virtual {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/widget/GridView;-><init>(Landroid/content/Context;)V

    .line 986
    invoke-virtual {v1, v3}, Landroid/widget/GridView;->setChoiceMode(I)V

    .line 987
    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setNumColumns(I)V

    .line 988
    iget-object v2, p0, Lcom/uhf/setting/PoweFrequencyFragment;->getFrqRange:[I

    array-length v2, v2

    new-array v2, v2, [Ljava/lang/Integer;

    const/4 v3, 0x0

    .line 989
    :goto_2
    iget-object v4, p0, Lcom/uhf/setting/PoweFrequencyFragment;->getFrqRange:[I

    array-length v5, v4

    if-ge v3, v5, :cond_6

    .line 990
    aget v4, v4, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 992
    :cond_6
    new-instance v3, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x109000f

    invoke-direct {v3, v4, v5, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 993
    new-instance v2, Lcom/uhf/setting/PoweFrequencyFragment$4;

    invoke-direct {v2, p0}, Lcom/uhf/setting/PoweFrequencyFragment$4;-><init>(Lcom/uhf/setting/PoweFrequencyFragment;)V

    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1004
    invoke-virtual {v1, v3}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1005
    iget-object v2, p0, Lcom/uhf/setting/PoweFrequencyFragment;->ad:Landroid/app/AlertDialog;

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 1006
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->ad:Landroid/app/AlertDialog;

    const/4 v2, -0x1

    const v3, 0x7f0f0038

    invoke-virtual {p0, v3}, Lcom/uhf/setting/PoweFrequencyFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/uhf/setting/PoweFrequencyFragment$5;

    invoke-direct {v4, p0, v0}, Lcom/uhf/setting/PoweFrequencyFragment$5;-><init>(Lcom/uhf/setting/PoweFrequencyFragment;I)V

    invoke-virtual {v1, v2, v3, v4}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 1021
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->ad:Landroid/app/AlertDialog;

    const/4 v1, -0x2

    const v2, 0x7f0f0029

    invoke-virtual {p0, v2}, Lcom/uhf/setting/PoweFrequencyFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/uhf/setting/PoweFrequencyFragment$6;

    invoke-direct {v3, p0}, Lcom/uhf/setting/PoweFrequencyFragment$6;-><init>(Lcom/uhf/setting/PoweFrequencyFragment;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 1028
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->ad:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->create()V

    .line 1029
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->ad:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    :cond_7
    return-void
.end method

.method private setEncode()V
    .locals 2

    .line 848
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->sp_encode:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 849
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/uhf/base/UHFManager;->setGen2Decode(I)Z

    move-result v0

    .line 850
    invoke-direct {p0, v0}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    return-void
.end method

.method private setPower()V
    .locals 3

    .line 463
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 464
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "value = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 465
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/uhf/base/UHFManager;->powerSet(I)Z

    move-result v1

    .line 466
    invoke-direct {p0, v1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    if-eqz v1, :cond_0

    .line 467
    sget-boolean v1, Lcom/uhf/uhfdemo/MyApp;->saveSet:Z

    if-eqz v1, :cond_0

    .line 468
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v1

    const-string v2, "power"

    invoke-virtual {v1, v2, v0}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z

    :cond_0
    return-void
.end method

.method private setPower1()V
    .locals 4

    .line 472
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 473
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "value = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 474
    sget-boolean v1, Lcom/uhf/uhfdemo/MyApp;->powerChange:Z

    const/4 v2, 0x5

    if-eqz v1, :cond_1

    const-string v1, "setPower"

    if-gt v0, v2, :cond_0

    if-ltz v0, :cond_0

    .line 476
    sput v0, Lcom/uhf/uhfdemo/MyApp;->powerSize:I

    .line 478
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v0

    sget v3, Lcom/uhf/uhfdemo/MyApp;->powerSize:I

    invoke-virtual {v0, v1, v3}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z

    move v0, v2

    goto :goto_0

    .line 480
    :cond_0
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z

    :cond_1
    :goto_0
    const/16 v1, 0x1e

    if-lt v0, v1, :cond_2

    .line 484
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    const/16 v2, 0x21

    invoke-virtual {v1, v2}, Lcom/uhf/base/UHFManager;->powerSet(I)Z

    move-result v1

    .line 485
    sput v0, Lcom/uhf/uhfdemo/MyApp;->MaxPower:I

    goto :goto_1

    .line 487
    :cond_2
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    add-int/lit8 v0, v0, 0x3

    invoke-virtual {v1, v0}, Lcom/uhf/base/UHFManager;->powerSet(I)Z

    move-result v1

    .line 488
    :goto_1
    invoke-direct {p0, v1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    return-void
.end method

.method private setReadPower()V
    .locals 4

    .line 867
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerReadGet:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 868
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "value = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 869
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->getReadWritePower()[I

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    .line 871
    invoke-direct {p0, v0}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    return-void

    .line 874
    :cond_0
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v2

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-virtual {v2, v0, v1}, Lcom/uhf/base/UHFManager;->setReadWritePower(II)Z

    move-result v0

    .line 875
    invoke-direct {p0, v0}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    return-void
.end method

.method private setResult(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const p1, 0x7f0f00b3

    .line 1035
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    :cond_0
    const p1, 0x7f0f003d

    .line 1037
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    :goto_0
    return-void
.end method

.method private setResult_New(I)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const p1, 0x7f0f00b3

    .line 1042
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    :cond_0
    const p1, 0x7f0f003d

    .line 1044
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    :goto_0
    return-void
.end method

.method private setTarget()V
    .locals 2

    .line 824
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->sp_target:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 825
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/uhf/base/UHFManager;->setGen2Target(I)Z

    move-result v0

    .line 826
    invoke-direct {p0, v0}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    return-void
.end method

.method private setWritePower()V
    .locals 4

    .line 855
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->powerWriteGet:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 856
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "value = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 857
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->getReadWritePower()[I

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 859
    invoke-direct {p0, v2}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    return-void

    .line 862
    :cond_0
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v3

    invoke-virtual {v3}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v3

    aget v1, v1, v2

    invoke-virtual {v3, v1, v0}, Lcom/uhf/base/UHFManager;->setReadWritePower(II)Z

    move-result v0

    .line 863
    invoke-direct {p0, v0}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    return-void
.end method

.method private setiDataCustomGroupReadMode()V
    .locals 4

    .line 806
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->iDataCustomGroupReadMode:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 807
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/uhf/base/UHFManager;->setGroupReadMode(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 809
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v2

    const-string v3, "GroupReadMode"

    invoke-virtual {v2, v3, v0}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z

    .line 811
    :cond_0
    invoke-direct {p0, v1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 492
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09000b

    if-eq p1, v0, :cond_3e

    const v0, 0x7f090082

    const/4 v1, 0x0

    if-eq p1, v0, :cond_3d

    const v0, 0x7f090144

    const/4 v2, 0x1

    if-eq p1, v0, :cond_3b

    const/4 v0, -0x1

    const/4 v3, 0x3

    const/4 v4, 0x2

    packed-switch p1, :pswitch_data_0

    const/4 v5, 0x6

    const-string v6, ""

    const/4 v7, 0x5

    const/4 v8, 0x4

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    goto/16 :goto_12

    .line 763
    :pswitch_0
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->sp_tid_filter:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    invoke-virtual {p1, v1}, Lcom/uhf/base/UHFManager;->setTidRepetition(Z)Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 781
    :pswitch_1
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->setTarget()V

    goto/16 :goto_12

    .line 548
    :pswitch_2
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->sesionMode:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    .line 549
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/uhf/base/UHFManager;->sessionModeSet(I)Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 563
    :pswitch_3
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->inventory_time:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 564
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->sleep_time:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 565
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 568
    :cond_1
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->poweroff_save:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    .line 569
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2, p1, v0, v1}, Lcom/uhf/base/UHFManager;->inventoryWaitTime_Set(IIZ)Z

    move-result p1

    .line 570
    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    :cond_2
    :goto_0
    const p1, 0x7f0f00bb

    .line 566
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto/16 :goto_12

    .line 606
    :pswitch_4
    sget-boolean p1, Lcom/uhf/uhfdemo/MyApp;->if7100Module:Z

    const-string v0, "inventoryMode"

    if-eqz p1, :cond_7

    .line 607
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-nez p1, :cond_3

    move v3, v8

    goto :goto_1

    .line 609
    :cond_3
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-ne p1, v2, :cond_4

    goto :goto_1

    .line 611
    :cond_4
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-ne p1, v4, :cond_5

    move v3, v7

    goto :goto_1

    .line 613
    :cond_5
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-ne p1, v3, :cond_6

    move v3, v5

    goto :goto_1

    :cond_6
    move v3, v1

    .line 616
    :goto_1
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/uhf/base/UHFManager;->slrInventoryModeSet(I)Z

    move-result p1

    .line 617
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->saveSet:Z

    if-eqz v2, :cond_12

    .line 618
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v2

    invoke-virtual {v2, v0, v3}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z

    goto/16 :goto_7

    .line 619
    :cond_7
    sget-boolean p1, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    if-eqz p1, :cond_b

    .line 620
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-nez p1, :cond_9

    :cond_8
    move v4, v1

    goto :goto_2

    .line 622
    :cond_9
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-ne p1, v2, :cond_a

    move v4, v2

    goto :goto_2

    .line 624
    :cond_a
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-ne p1, v4, :cond_8

    .line 627
    :goto_2
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, v4, v2}, Lcom/uhf/base/UHFManager;->inventoryModelSet(IZ)Z

    move-result p1

    :goto_3
    move v3, v4

    goto/16 :goto_7

    .line 628
    :cond_b
    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object p1

    sget-object v3, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    if-ne p1, v3, :cond_e

    .line 629
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-nez p1, :cond_c

    move v4, v8

    goto :goto_4

    .line 631
    :cond_c
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-ne p1, v2, :cond_d

    goto :goto_4

    :cond_d
    move v4, v1

    .line 634
    :goto_4
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/uhf/base/UHFManager;->slrInventoryModeSet(I)Z

    move-result p1

    goto :goto_3

    .line 635
    :cond_e
    sget-object p1, Lcom/uhf/base/UHFModuleType;->GX_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v3

    if-ne p1, v3, :cond_f

    .line 636
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v3

    .line 637
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, v3, v2}, Lcom/uhf/base/UHFManager;->inventoryModelSet(IZ)Z

    move-result p1

    goto :goto_7

    .line 639
    :cond_f
    sget-boolean p1, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    if-eqz p1, :cond_10

    .line 640
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    iget-object v2, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    iget-object v3, p0, Lcom/uhf/setting/PoweFrequencyFragment;->save_inv_mode:Landroid/widget/CheckBox;

    invoke-virtual {v3}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v3

    invoke-virtual {p1, v2, v3}, Lcom/uhf/base/UHFManager;->inventoryModelSet(IZ)Z

    move-result p1

    :goto_5
    move v3, v1

    goto :goto_7

    .line 642
    :cond_10
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    iget-object v3, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {v3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v3

    if-nez v3, :cond_11

    goto :goto_6

    :cond_11
    move v2, v8

    :goto_6
    iget-object v3, p0, Lcom/uhf/setting/PoweFrequencyFragment;->save_inv_mode:Landroid/widget/CheckBox;

    invoke-virtual {v3}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v3

    invoke-virtual {p1, v2, v3}, Lcom/uhf/base/UHFManager;->inventoryModelSet(IZ)Z

    move-result p1

    goto :goto_5

    .line 644
    :cond_12
    :goto_7
    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    .line 645
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->isZhuYanCustom:Z

    if-eqz v2, :cond_3f

    if-eqz p1, :cond_13

    .line 646
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->save_inv_mode:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_13

    .line 647
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object p1

    invoke-virtual {p1, v0, v3}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z

    :cond_13
    if-ne v3, v8, :cond_3f

    .line 650
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/uhf/base/UHFManager;->sessionModeSet(I)Z

    goto/16 :goto_12

    .line 793
    :pswitch_5
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->setiDataCustomGroupReadMode()V

    goto/16 :goto_12

    .line 583
    :pswitch_6
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->selectFrq()V

    goto/16 :goto_12

    .line 757
    :pswitch_7
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->sp_fastid:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/uhf/base/UHFManager;->setFasTidMode(I)Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 790
    :pswitch_8
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->setEncode()V

    goto/16 :goto_12

    .line 505
    :pswitch_9
    sget-boolean p1, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    if-eqz p1, :cond_14

    sget-boolean p1, Lcom/uhf/uhfdemo/MyApp;->if7100Module:Z

    if-nez p1, :cond_14

    .line 506
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    goto :goto_9

    .line 507
    :cond_14
    sget-boolean p1, Lcom/uhf/uhfdemo/MyApp;->if7100Module:Z

    if-eqz p1, :cond_16

    .line 508
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-eqz p1, :cond_19

    if-eq p1, v2, :cond_15

    if-eq p1, v4, :cond_18

    goto :goto_8

    :cond_15
    move v2, v4

    goto :goto_9

    .line 523
    :cond_16
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-eqz p1, :cond_19

    if-eq p1, v2, :cond_18

    if-eq p1, v4, :cond_17

    :goto_8
    move v2, p1

    goto :goto_9

    :cond_17
    move v2, v7

    goto :goto_9

    :cond_18
    move v2, v3

    .line 538
    :cond_19
    :goto_9
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "postion = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 539
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/uhf/base/UHFManager;->frequencyModeSet(I)Z

    move-result p1

    .line 540
    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    if-eqz p1, :cond_3f

    .line 541
    sget-boolean p1, Lcom/uhf/uhfdemo/MyApp;->saveSet:Z

    if-eqz p1, :cond_3f

    .line 542
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object p1

    const-string v0, "frequencyModeSet"

    invoke-virtual {p1, v0, v2}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z

    goto/16 :goto_12

    .line 775
    :pswitch_a
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->setWritePower()V

    goto/16 :goto_12

    .line 769
    :pswitch_b
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->setReadPower()V

    goto/16 :goto_12

    .line 735
    :pswitch_c
    sget-object p1, Lcom/uhf/base/UHFModuleType;->RM_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v0

    if-ne p1, v0, :cond_1a

    .line 736
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->protocolType:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/uhf/base/UHFManager;->setRFIDProtocolStandard(I)Z

    move-result p1

    .line 737
    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    if-eqz p1, :cond_3f

    .line 739
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->protocolType:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    add-int/2addr p1, v2

    sput p1, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    goto/16 :goto_12

    .line 740
    :cond_1a
    sget-object p1, Lcom/uhf/base/UHFModuleType;->GX_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v0

    if-ne p1, v0, :cond_3f

    .line 741
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->protocolType:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    if-eq p1, v2, :cond_1b

    if-eq p1, v4, :cond_1c

    move v3, p1

    goto :goto_a

    :cond_1b
    move v3, v4

    .line 752
    :cond_1c
    :goto_a
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/uhf/base/UHFManager;->setRFIDProtocolStandard(I)Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    add-int/2addr v3, v2

    .line 753
    sput v3, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    goto/16 :goto_12

    .line 496
    :pswitch_d
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->setPower()V

    goto/16 :goto_12

    .line 694
    :pswitch_e
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/base/UHFManager;->getModuleTemp()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1d

    .line 696
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->showtemp:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 697
    invoke-direct {p0, v2}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 699
    :cond_1d
    invoke-direct {p0, v1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 784
    :pswitch_f
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getTarget()V

    goto/16 :goto_12

    .line 554
    :pswitch_10
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/base/UHFManager;->sessionModeGet()I

    move-result p1

    if-le p1, v0, :cond_1e

    if-ge p1, v8, :cond_1e

    move v1, v2

    :cond_1e
    if-eqz v1, :cond_1f

    .line 557
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->sesionMode:Landroid/widget/Spinner;

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 559
    :cond_1f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 560
    invoke-direct {p0, v1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 574
    :pswitch_11
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/base/UHFManager;->inventoryWaitTime_Get()[I

    move-result-object p1

    if-nez p1, :cond_20

    .line 576
    invoke-direct {p0, v1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 578
    :cond_20
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->inventory_time:Landroid/widget/EditText;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget v1, p1, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 579
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->sleep_time:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    aget p1, p1, v2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_12

    .line 656
    :pswitch_12
    sget-boolean p1, Lcom/uhf/uhfdemo/MyApp;->if7100Module:Z

    if-eqz p1, :cond_27

    .line 657
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/base/UHFManager;->slrInventoryModelGet()I

    move-result p1

    if-ne p1, v8, :cond_21

    .line 659
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_b

    :cond_21
    if-ne p1, v3, :cond_22

    .line 661
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_b

    :cond_22
    if-ne p1, v7, :cond_23

    .line 663
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {v0, v4}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_b

    :cond_23
    if-ne p1, v5, :cond_24

    .line 665
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_24
    :goto_b
    if-eq p1, v8, :cond_25

    if-eq p1, v3, :cond_25

    if-eq p1, v7, :cond_25

    if-ne p1, v5, :cond_26

    :cond_25
    move v1, v2

    .line 667
    :cond_26
    invoke-direct {p0, v1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 668
    :cond_27
    sget-boolean p1, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    if-eqz p1, :cond_29

    .line 669
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/base/UHFManager;->inventoryModelGet()I

    move-result p1

    .line 670
    iget-object v3, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {v3, p1}, Landroid/widget/Spinner;->setSelection(I)V

    if-le p1, v0, :cond_28

    move v1, v2

    .line 671
    :cond_28
    invoke-direct {p0, v1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 672
    :cond_29
    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object p1

    sget-object v0, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    if-ne p1, v0, :cond_2e

    .line 673
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/base/UHFManager;->slrInventoryModelGet()I

    move-result p1

    if-ne p1, v8, :cond_2a

    .line 675
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_c

    :cond_2a
    if-ne p1, v4, :cond_2b

    .line 677
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_2b
    :goto_c
    if-eq p1, v8, :cond_2c

    if-ne p1, v4, :cond_2d

    :cond_2c
    move v1, v2

    .line 679
    :cond_2d
    invoke-direct {p0, v1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 681
    :cond_2e
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/base/UHFManager;->inventoryModelGet()I

    move-result p1

    if-ltz p1, :cond_2f

    if-ge p1, v7, :cond_2f

    move v0, v2

    goto :goto_d

    :cond_2f
    move v0, v1

    :goto_d
    if-eqz v0, :cond_32

    .line 684
    sget-boolean v3, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    if-eqz v3, :cond_30

    .line 685
    iget-object v1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {v1, p1}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_f

    .line 687
    :cond_30
    iget-object v3, p0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    if-ne p1, v2, :cond_31

    goto :goto_e

    :cond_31
    move v1, v2

    :goto_e
    invoke-virtual {v3, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 689
    :cond_32
    :goto_f
    invoke-direct {p0, v0}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 796
    :pswitch_13
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getiDataCustomGroupReadMode()V

    goto/16 :goto_12

    .line 586
    :pswitch_14
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->showNeedList:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 590
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/base/UHFManager;->frequenceRange_Get()[I

    move-result-object p1

    if-nez p1, :cond_33

    .line 592
    invoke-direct {p0, v1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    return-void

    .line 595
    :cond_33
    :goto_10
    array-length v0, p1

    if-ge v1, v0, :cond_35

    .line 596
    array-length v0, p1

    sub-int/2addr v0, v2

    if-ge v1, v0, :cond_34

    .line 597
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->showNeedList:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget v4, p1, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    goto :goto_11

    .line 599
    :cond_34
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->showNeedList:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget v4, p1, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    :goto_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 601
    :cond_35
    invoke-direct {p0, v2}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 787
    :pswitch_15
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getEncode()V

    goto/16 :goto_12

    .line 545
    :pswitch_16
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getAreaFrequency()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 778
    :pswitch_17
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getWritePower()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 772
    :pswitch_18
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getReadPower()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 714
    :pswitch_19
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/base/UHFManager;->getRFIDProtocolStandard()I

    move-result p1

    .line 715
    sget-object v5, Lcom/uhf/base/UHFModuleType;->RM_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v6

    if-ne v5, v6, :cond_37

    if-le p1, v0, :cond_36

    .line 717
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment;->protocolType:Landroid/widget/Spinner;

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 718
    invoke-direct {p0, v2}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 719
    :cond_36
    invoke-direct {p0, v1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 720
    :cond_37
    sget-object v0, Lcom/uhf/base/UHFModuleType;->GX_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v5

    if-ne v0, v5, :cond_3f

    if-nez p1, :cond_38

    .line 722
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->protocolType:Landroid/widget/Spinner;

    invoke-virtual {p1, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 723
    invoke-direct {p0, v2}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    :cond_38
    if-ne p1, v4, :cond_39

    .line 725
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->protocolType:Landroid/widget/Spinner;

    invoke-virtual {p1, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 726
    invoke-direct {p0, v2}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    :cond_39
    if-ne p1, v3, :cond_3a

    .line 728
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->protocolType:Landroid/widget/Spinner;

    invoke-virtual {p1, v4}, Landroid/widget/Spinner;->setSelection(I)V

    .line 729
    invoke-direct {p0, v2}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 731
    :cond_3a
    invoke-direct {p0, v1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 499
    :pswitch_1a
    invoke-direct {p0}, Lcom/uhf/setting/PoweFrequencyFragment;->initPower()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    goto/16 :goto_12

    .line 703
    :cond_3b
    sput-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifAutoStopLabel:Z

    .line 704
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->stop_time:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3c

    .line 705
    sput-boolean v1, Lcom/uhf/uhfdemo/MyApp;->ifAutoStopLabel:Z

    goto :goto_12

    .line 707
    :cond_3c
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->stop_time:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    sput p1, Lcom/uhf/uhfdemo/MyApp;->stopLabelTime:I

    goto :goto_12

    .line 711
    :cond_3d
    sput-boolean v1, Lcom/uhf/uhfdemo/MyApp;->ifAutoStopLabel:Z

    goto :goto_12

    .line 766
    :cond_3e
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->Et_times:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->Et_num:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->Et_work_time:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->Et_sleep_time:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment;->Et_tag_num:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual/range {v0 .. v5}, Lcom/uhf/base/UHFManager;->setQuickModeParams(IIIII)Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->setResult(Z)V

    :cond_3f
    :goto_12
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f0900b3
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x7f0900ba
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x7f090116
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c001f

    const/4 v0, 0x0

    .line 57
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 88
    invoke-super/range {p0 .. p2}, Lcom/uhf/event/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 89
    invoke-direct/range {p0 .. p1}, Lcom/uhf/setting/PoweFrequencyFragment;->initView(Landroid/view/View;)V

    const v2, 0x7f090136

    .line 90
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    iput-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->sp_fastid:Landroid/widget/Spinner;

    const v2, 0x7f09013a

    .line 91
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    iput-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->sp_tid_filter:Landroid/widget/Spinner;

    const v2, 0x7f0900b9

    .line 92
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f09011c

    .line 93
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f090123

    .line 94
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f090129

    .line 95
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->showNeedList:Landroid/widget/TextView;

    const v2, 0x7f0900ec

    .line 96
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    iput-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    const v2, 0x7f090068

    .line 97
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    iput-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    const v2, 0x7f090113

    .line 98
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    iput-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->sesionMode:Landroid/widget/Spinner;

    const v2, 0x7f0900d1

    .line 99
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    iput-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    const v2, 0x7f090101

    .line 100
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    iput-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->save_inv_mode:Landroid/widget/CheckBox;

    const v2, 0x7f090133

    .line 101
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    new-instance v3, Lcom/uhf/setting/PoweFrequencyFragment$1;

    invoke-direct {v3, v0}, Lcom/uhf/setting/PoweFrequencyFragment$1;-><init>(Lcom/uhf/setting/PoweFrequencyFragment;)V

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v2, 0x7f090001

    .line 108
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    new-instance v3, Lcom/uhf/setting/PoweFrequencyFragment$2;

    invoke-direct {v3, v0}, Lcom/uhf/setting/PoweFrequencyFragment$2;-><init>(Lcom/uhf/setting/PoweFrequencyFragment;)V

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v2, 0x7f0900fa

    .line 115
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    new-instance v4, Lcom/uhf/setting/PoweFrequencyFragment$3;

    invoke-direct {v4, v0}, Lcom/uhf/setting/PoweFrequencyFragment$3;-><init>(Lcom/uhf/setting/PoweFrequencyFragment;)V

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v3, 0x7f090145

    .line 121
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    iput-object v3, v0, Lcom/uhf/setting/PoweFrequencyFragment;->stop_time:Landroid/widget/EditText;

    const v3, 0x7f090144

    .line 122
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f090082

    .line 123
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f0900c0

    .line 125
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f090116

    .line 126
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f0900b3

    .line 127
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f09011a

    .line 128
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f0900b7

    .line 129
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f090115

    .line 130
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    const v4, 0x7f090121

    .line 131
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 132
    invoke-virtual {v4, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v5, 0x7f0900be

    .line 133
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Button;

    .line 134
    invoke-virtual {v5, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v6, 0x7f09011d

    .line 135
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v6, 0x7f0900ba

    .line 136
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v6, 0x7f09011f

    .line 137
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Button;

    .line 138
    invoke-virtual {v6, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v7, 0x7f0900bc

    .line 139
    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/Button;

    .line 140
    invoke-virtual {v7, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v8, 0x7f0900b4

    .line 141
    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v8, 0x7f090117

    .line 142
    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v8, 0x7f0900f2

    .line 143
    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/Spinner;

    iput-object v8, v0, Lcom/uhf/setting/PoweFrequencyFragment;->protocolType:Landroid/widget/Spinner;

    const v8, 0x7f09012b

    .line 145
    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/EditText;

    iput-object v8, v0, Lcom/uhf/setting/PoweFrequencyFragment;->showtemp:Landroid/widget/EditText;

    const v8, 0x7f09015f

    .line 146
    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout;

    iput-object v8, v0, Lcom/uhf/setting/PoweFrequencyFragment;->temp:Landroid/widget/LinearLayout;

    const v8, 0x7f0900d3

    .line 147
    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/EditText;

    iput-object v8, v0, Lcom/uhf/setting/PoweFrequencyFragment;->inventory_time:Landroid/widget/EditText;

    const v8, 0x7f09012e

    .line 148
    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/EditText;

    iput-object v8, v0, Lcom/uhf/setting/PoweFrequencyFragment;->sleep_time:Landroid/widget/EditText;

    const v8, 0x7f0900ef

    .line 149
    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/CheckBox;

    iput-object v9, v0, Lcom/uhf/setting/PoweFrequencyFragment;->poweroff_save:Landroid/widget/CheckBox;

    const v9, 0x7f090120

    .line 150
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v9, 0x7f0900bd

    .line 151
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v9, 0x7f09015c

    .line 154
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/Spinner;

    iput-object v9, v0, Lcom/uhf/setting/PoweFrequencyFragment;->sp_target:Landroid/widget/Spinner;

    const v9, 0x7f09008b

    .line 155
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/Spinner;

    iput-object v9, v0, Lcom/uhf/setting/PoweFrequencyFragment;->sp_encode:Landroid/widget/Spinner;

    const v9, 0x7f0900bf

    .line 156
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v9, 0x7f090122

    .line 157
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v9, 0x7f0900b8

    .line 158
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v9, 0x7f09011b

    .line 159
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v9, 0x7f0900c9

    .line 162
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/Spinner;

    iput-object v9, v0, Lcom/uhf/setting/PoweFrequencyFragment;->iDataCustomGroupReadMode:Landroid/widget/Spinner;

    const v9, 0x7f09011e

    .line 163
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v9, 0x7f0900bb

    .line 164
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v9, 0x7f0900ed

    .line 167
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/Spinner;

    iput-object v9, v0, Lcom/uhf/setting/PoweFrequencyFragment;->powerReadGet:Landroid/widget/Spinner;

    const v9, 0x7f0900ee

    .line 168
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/Spinner;

    iput-object v9, v0, Lcom/uhf/setting/PoweFrequencyFragment;->powerWriteGet:Landroid/widget/Spinner;

    const v9, 0x7f090118

    .line 169
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v9, 0x7f0900b5

    .line 170
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v9, 0x7f090119

    .line 171
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v9, 0x7f0900b6

    .line 172
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 176
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v9

    invoke-virtual {v9}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v9

    invoke-virtual {v9}, Lcom/uhf/base/UHFManager;->ifJ06()Z

    move-result v9

    iput-boolean v9, v0, Lcom/uhf/setting/PoweFrequencyFragment;->ifJ06:Z

    .line 180
    sget-boolean v9, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    const v10, 0x1090008

    const/16 v11, 0x8

    const/4 v12, 0x0

    if-nez v9, :cond_1

    .line 181
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v9

    invoke-virtual {v9}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v9

    invoke-virtual {v9}, Lcom/uhf/base/UHFManager;->firmwareVerGet()Ljava/lang/String;

    move-result-object v9

    const/4 v13, 0x1

    invoke-virtual {v9, v12, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 182
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "firmwareVersion = "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    const/4 v13, 0x2

    if-ge v9, v13, :cond_0

    .line 184
    iget-object v9, v0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    new-instance v13, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v14

    invoke-static {v14}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/content/Context;

    .line 185
    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    const v2, 0x7f030008

    invoke-virtual {v15, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    invoke-direct {v13, v14, v10, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 184
    invoke-virtual {v9, v13}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    goto :goto_0

    .line 187
    :cond_0
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    new-instance v9, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v13

    invoke-static {v13}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/content/Context;

    .line 188
    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    const v15, 0x7f030007

    invoke-virtual {v14, v15}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v14

    invoke-direct {v9, v13, v10, v14}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 187
    invoke-virtual {v2, v9}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 190
    :goto_0
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    new-instance v9, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v13

    .line 191
    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    const v15, 0x7f030013

    invoke-virtual {v14, v15}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v14

    invoke-direct {v9, v13, v10, v14}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 190
    invoke-virtual {v2, v9}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 192
    invoke-virtual {v5, v11}, Landroid/widget/Button;->setVisibility(I)V

    .line 193
    invoke-virtual {v4, v11}, Landroid/widget/Button;->setVisibility(I)V

    .line 194
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 196
    :cond_1
    sget-object v2, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v3

    const v4, 0x7f0900b1

    const v5, 0x1090009

    if-ne v2, v3, :cond_3

    .line 197
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    .line 198
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    .line 199
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    new-instance v3, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v9

    invoke-static {v9}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/content/Context;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    const v14, 0x7f030016

    invoke-virtual {v13, v14}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v13

    invoke-direct {v3, v9, v5, v13}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 200
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->if5100Module:Z

    if-nez v2, :cond_2

    .line 201
    invoke-virtual {v6, v12}, Landroid/widget/Button;->setVisibility(I)V

    .line 202
    invoke-virtual {v7, v12}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1

    .line 204
    :cond_2
    invoke-virtual {v6, v11}, Landroid/widget/Button;->setVisibility(I)V

    .line 205
    invoke-virtual {v7, v11}, Landroid/widget/Button;->setVisibility(I)V

    .line 207
    :goto_1
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->save_inv_mode:Landroid/widget/CheckBox;

    invoke-virtual {v2, v11}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 208
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->isZhuYanCustom:Z

    if-eqz v2, :cond_3

    .line 209
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->if5100Module:Z

    if-nez v2, :cond_3

    .line 210
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->save_inv_mode:Landroid/widget/CheckBox;

    invoke-virtual {v2, v12}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 213
    :cond_3
    sget-object v2, Lcom/uhf/base/UHFModuleType;->RM_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v3

    const v9, 0x7f090114

    const v13, 0x7f0900f3

    const v14, 0x7f0900f4

    if-ne v2, v3, :cond_4

    .line 214
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    .line 215
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    .line 216
    invoke-virtual {v1, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    .line 217
    invoke-virtual {v1, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    .line 218
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->protocolType:Landroid/widget/Spinner;

    new-instance v3, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v15

    invoke-static {v15}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/content/Context;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v13, 0x7f030014

    invoke-virtual {v10, v13}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v10

    invoke-direct {v3, v15, v5, v10}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 219
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    new-instance v3, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/content/Context;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    const/high16 v15, 0x7f030000

    invoke-virtual {v13, v15}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v13

    invoke-direct {v3, v10, v5, v13}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 220
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->save_inv_mode:Landroid/widget/CheckBox;

    invoke-virtual {v2, v11}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 221
    invoke-virtual {v6, v12}, Landroid/widget/Button;->setVisibility(I)V

    .line 222
    invoke-virtual {v7, v12}, Landroid/widget/Button;->setVisibility(I)V

    .line 223
    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    .line 225
    :cond_4
    sget-object v2, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v3

    const v10, 0x7f09012f

    if-ne v2, v3, :cond_5

    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->if7100Module:Z

    if-eqz v2, :cond_5

    .line 226
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->area_frequency:Landroid/widget/Spinner;

    new-instance v3, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v13

    invoke-static {v13}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/content/Context;

    .line 227
    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    const v9, 0x7f030006

    invoke-virtual {v15, v9}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v9

    invoke-direct {v3, v13, v5, v9}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 226
    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 228
    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/view/View;->setVisibility(I)V

    .line 229
    invoke-virtual {v6, v12}, Landroid/widget/Button;->setVisibility(I)V

    .line 230
    invoke-virtual {v7, v12}, Landroid/widget/Button;->setVisibility(I)V

    .line 231
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    .line 232
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    new-instance v3, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/Context;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f030003

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v6, v5, v7}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 233
    invoke-virtual {v1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/view/View;->setVisibility(I)V

    .line 234
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    const v2, 0x7f0900ca

    .line 237
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    .line 239
    :cond_5
    sget-object v2, Lcom/uhf/base/UHFModuleType;->GX_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v3

    if-ne v2, v3, :cond_6

    .line 240
    invoke-virtual {v1, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    const v2, 0x7f0900f3

    .line 241
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    .line 242
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->protocolType:Landroid/widget/Spinner;

    new-instance v3, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/Context;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f030015

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v6, v5, v7}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 243
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->invMode:Landroid/widget/Spinner;

    new-instance v3, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/Context;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f030012

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v6, v5, v7}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 244
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/view/View;->setVisibility(I)V

    .line 245
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->temp:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 248
    :cond_6
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->if5100Module:Z

    const/16 v3, 0x1a

    const/16 v4, 0x1f

    const/4 v6, 0x5

    if-eqz v2, :cond_8

    .line 249
    invoke-virtual {v1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/view/View;->setVisibility(I)V

    const v2, 0x7f090114

    .line 250
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/view/View;->setVisibility(I)V

    .line 251
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->powerChange:Z

    const/16 v7, 0x1e

    if-nez v2, :cond_7

    new-array v2, v3, [Ljava/lang/Integer;

    :goto_2
    if-gt v6, v7, :cond_14

    add-int/lit8 v3, v6, -0x5

    .line 254
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_7
    new-array v2, v4, [Ljava/lang/Integer;

    move v3, v12

    :goto_3
    if-gt v3, v7, :cond_14

    .line 259
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 263
    :cond_8
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->powerChange:Z

    const v7, 0x7f090171

    const/16 v8, 0xb

    if-nez v2, :cond_c

    .line 264
    iget-boolean v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->ifJ06:Z

    if-eqz v2, :cond_9

    move v3, v8

    goto :goto_4

    :cond_9
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    if-eqz v2, :cond_a

    const/16 v3, 0x1d

    .line 265
    :cond_a
    :goto_4
    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iget-boolean v4, v0, Lcom/uhf/setting/PoweFrequencyFragment;->ifJ06:Z

    if-eqz v4, :cond_b

    goto :goto_5

    :cond_b
    move v11, v12

    :goto_5
    invoke-virtual {v2, v11}, Landroid/view/View;->setVisibility(I)V

    .line 266
    new-array v2, v3, [Ljava/lang/Integer;

    goto :goto_8

    .line 268
    :cond_c
    iget-boolean v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->ifJ06:Z

    if-eqz v2, :cond_d

    move v4, v8

    goto :goto_6

    :cond_d
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    if-eqz v2, :cond_e

    const/16 v4, 0x22

    .line 269
    :cond_e
    :goto_6
    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iget-boolean v3, v0, Lcom/uhf/setting/PoweFrequencyFragment;->ifJ06:Z

    if-eqz v3, :cond_f

    goto :goto_7

    :cond_f
    move v11, v12

    :goto_7
    invoke-virtual {v2, v11}, Landroid/view/View;->setVisibility(I)V

    .line 270
    new-array v2, v4, [Ljava/lang/Integer;

    .line 272
    :goto_8
    sget-boolean v3, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    const/16 v4, 0x21

    const/16 v7, 0xa

    if-eqz v3, :cond_10

    const/16 v2, 0x18

    new-array v2, v2, [Ljava/lang/Integer;

    :goto_9
    if-gt v7, v4, :cond_14

    add-int/lit8 v3, v7, -0xa

    .line 276
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v2, v3

    add-int/lit8 v7, v7, 0x1

    goto :goto_9

    .line 279
    :cond_10
    sget-boolean v3, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    if-eqz v3, :cond_12

    .line 280
    sget-boolean v3, Lcom/uhf/uhfdemo/MyApp;->powerChange:Z

    if-nez v3, :cond_11

    :goto_a
    if-gt v6, v4, :cond_14

    add-int/lit8 v3, v6, -0x5

    .line 282
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v2, v3

    add-int/lit8 v6, v6, 0x1

    goto :goto_a

    :cond_11
    move v3, v12

    :goto_b
    if-gt v3, v4, :cond_14

    .line 286
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 289
    :cond_12
    iget-boolean v3, v0, Lcom/uhf/setting/PoweFrequencyFragment;->ifJ06:Z

    if-eqz v3, :cond_13

    move v3, v12

    :goto_c
    if-gt v3, v7, :cond_14

    .line 291
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_13
    move v3, v12

    :goto_d
    const/16 v4, 0x19

    if-gt v3, v4, :cond_14

    .line 295
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    .line 299
    :cond_14
    new-instance v3, Landroid/widget/ArrayAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    const v6, 0x1090008

    invoke-direct {v3, v4, v6, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 300
    invoke-virtual {v3, v5}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 301
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->powerGet:Landroid/widget/Spinner;

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 302
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->powerWriteGet:Landroid/widget/Spinner;

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 303
    iget-object v2, v0, Lcom/uhf/setting/PoweFrequencyFragment;->powerReadGet:Landroid/widget/Spinner;

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 304
    invoke-direct/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->initPower()Z

    .line 305
    invoke-direct/range {p0 .. p0}, Lcom/uhf/setting/PoweFrequencyFragment;->getAreaFrequency()Z

    .line 306
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->isZhuYanCustom:Z

    if-eqz v2, :cond_15

    const v2, 0x7f0900fa

    .line 307
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v12}, Landroid/view/View;->setVisibility(I)V

    :cond_15
    return-void
.end method
