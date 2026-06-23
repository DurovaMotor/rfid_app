.class public Lcom/uhf/setting/TestFragment;
.super Lcom/uhf/event/BaseFragment;
.source "TestFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private Bt_Less_Power:Landroid/widget/Button;

.field private Bt_get_powerCompensation:Landroid/widget/Button;

.field private Bt_set_custom:Landroid/widget/Button;

.field private Bt_set_powerCompensation:Landroid/widget/Button;

.field private Bt_set_reset_time:Landroid/widget/Button;

.field private Et_one_num:Landroid/widget/EditText;

.field private Et_reset_time:Landroid/widget/EditText;

.field private Et_set_finish:Landroid/widget/EditText;

.field private Et_set_finish_two:Landroid/widget/EditText;

.field private Et_set_one:Landroid/widget/EditText;

.field private Et_set_start:Landroid/widget/EditText;

.field private Et_set_start_two:Landroid/widget/EditText;

.field private Et_set_two:Landroid/widget/EditText;

.field private Et_two_num:Landroid/widget/EditText;

.field private Sp_one:Landroid/widget/Spinner;

.field private Sp_three:Landroid/widget/Spinner;

.field private Sp_two:Landroid/widget/Spinner;

.field private lossPower:Landroid/widget/EditText;

.field private lossPowerTime:Landroid/widget/EditText;

.field private sec1_end:I

.field private sec1_start:I

.field private sec1_value:I

.field private sec2_end:I

.field private sec2_start:I

.field private sec2_value:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/uhf/event/BaseFragment;-><init>()V

    return-void
.end method

.method private ifNotNull()Z
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_start:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_finish:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_start_two:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_finish_two:Landroid/widget/EditText;

    .line 144
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_one:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_two:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private initView(Landroid/view/View;)V
    .locals 1

    const v0, 0x7f0900de

    .line 44
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->lossPower:Landroid/widget/EditText;

    const v0, 0x7f0900df

    .line 45
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->lossPowerTime:Landroid/widget/EditText;

    const v0, 0x7f090004

    .line 46
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Bt_Less_Power:Landroid/widget/Button;

    const v0, 0x7f09001a

    .line 47
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_start:Landroid/widget/EditText;

    const v0, 0x7f090016

    .line 48
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_finish:Landroid/widget/EditText;

    const v0, 0x7f09001b

    .line 49
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_start_two:Landroid/widget/EditText;

    const v0, 0x7f090017

    .line 50
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_finish_two:Landroid/widget/EditText;

    const v0, 0x7f090022

    .line 51
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_one:Landroid/widget/EditText;

    const v0, 0x7f09001c

    .line 52
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_two:Landroid/widget/EditText;

    const v0, 0x7f090009

    .line 53
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Bt_get_powerCompensation:Landroid/widget/Button;

    const v0, 0x7f09000c

    .line 54
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Bt_set_powerCompensation:Landroid/widget/Button;

    const v0, 0x7f09000a

    .line 56
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Bt_set_custom:Landroid/widget/Button;

    const v0, 0x7f09001e

    .line 57
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_one_num:Landroid/widget/EditText;

    const v0, 0x7f090026

    .line 58
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_two_num:Landroid/widget/EditText;

    const v0, 0x7f09002c

    .line 59
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Sp_one:Landroid/widget/Spinner;

    const v0, 0x7f09002e

    .line 60
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Sp_two:Landroid/widget/Spinner;

    const v0, 0x7f09002d

    .line 61
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Sp_three:Landroid/widget/Spinner;

    const v0, 0x7f09001f

    .line 62
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_reset_time:Landroid/widget/EditText;

    const v0, 0x7f09000d

    .line 63
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/uhf/setting/TestFragment;->Bt_set_reset_time:Landroid/widget/Button;

    .line 65
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->lossPowerTime:Landroid/widget/EditText;

    const-string v0, "10"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 66
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_set_start_two:Landroid/widget/EditText;

    const-string v0, "0"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 67
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_set_finish_two:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 68
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_set_two:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 69
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Bt_Less_Power:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Bt_set_powerCompensation:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Bt_get_powerCompensation:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Bt_set_custom:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Bt_set_reset_time:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setResult(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const p1, 0x7f0f00b3

    .line 149
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    :cond_0
    const p1, 0x7f0f003d

    .line 151
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    :goto_0
    return-void
.end method

.method private setResult_New(I)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const p1, 0x7f0f00b3

    .line 136
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    :cond_0
    const p1, 0x7f0f003d

    .line 138
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 78
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0f0036

    const/4 v1, 0x1

    const/4 v2, 0x0

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_1

    .line 125
    :sswitch_0
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_reset_time:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 126
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    return-void

    .line 129
    :cond_0
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_reset_time:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/uhf/base/UHFManager;->setRestartTime(I)Z

    goto/16 :goto_1

    .line 88
    :sswitch_1
    invoke-direct {p0}, Lcom/uhf/setting/TestFragment;->ifNotNull()Z

    move-result p1

    if-nez p1, :cond_1

    .line 89
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    return-void

    .line 92
    :cond_1
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_set_start:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/setting/TestFragment;->sec1_start:I

    .line 93
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_set_finish:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/setting/TestFragment;->sec1_end:I

    .line 94
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_set_start_two:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/setting/TestFragment;->sec2_start:I

    .line 95
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_set_finish_two:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/setting/TestFragment;->sec2_end:I

    .line 96
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_set_one:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/setting/TestFragment;->sec1_value:I

    .line 97
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_set_two:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/setting/TestFragment;->sec2_value:I

    .line 98
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    iget v1, p0, Lcom/uhf/setting/TestFragment;->sec1_start:I

    iget v2, p0, Lcom/uhf/setting/TestFragment;->sec1_end:I

    iget v3, p0, Lcom/uhf/setting/TestFragment;->sec1_value:I

    iget v4, p0, Lcom/uhf/setting/TestFragment;->sec2_start:I

    iget v5, p0, Lcom/uhf/setting/TestFragment;->sec2_end:I

    iget v6, p0, Lcom/uhf/setting/TestFragment;->sec2_value:I

    invoke-virtual/range {v0 .. v6}, Lcom/uhf/base/UHFManager;->setPowerCompensationr(IIIIII)Z

    move-result p1

    .line 99
    invoke-direct {p0, p1}, Lcom/uhf/setting/TestFragment;->setResult(Z)V

    goto/16 :goto_1

    .line 117
    :sswitch_2
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_one_num:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_two_num:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 121
    :cond_2
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_one_num:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Sp_one:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Et_two_num:Landroid/widget/EditText;

    .line 122
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Sp_two:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v4

    const/4 v5, 0x0

    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->Sp_three:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v6

    .line 121
    invoke-virtual/range {v0 .. v6}, Lcom/uhf/base/UHFManager;->setCustomParameter(IIIIII)Z

    goto/16 :goto_1

    .line 118
    :cond_3
    :goto_0
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    return-void

    :sswitch_3
    const-string p1, "TAG"

    const-string v0, "onClick: "

    .line 102
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/base/UHFManager;->getPowerCompensationr()[I

    move-result-object p1

    if-nez p1, :cond_4

    .line 105
    invoke-direct {p0, v2}, Lcom/uhf/setting/TestFragment;->setResult(Z)V

    return-void

    .line 108
    :cond_4
    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_start:Landroid/widget/EditText;

    aget v2, p1, v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 109
    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_finish:Landroid/widget/EditText;

    aget v2, p1, v1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 110
    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_one:Landroid/widget/EditText;

    const/4 v2, 0x2

    aget v2, p1, v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 111
    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_start_two:Landroid/widget/EditText;

    const/4 v2, 0x3

    aget v2, p1, v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 112
    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_finish_two:Landroid/widget/EditText;

    const/4 v2, 0x4

    aget v2, p1, v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 113
    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->Et_set_two:Landroid/widget/EditText;

    const/4 v2, 0x5

    aget p1, p1, v2

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 114
    invoke-direct {p0, v1}, Lcom/uhf/setting/TestFragment;->setResult(Z)V

    goto :goto_1

    .line 80
    :sswitch_4
    iget-object p1, p0, Lcom/uhf/setting/TestFragment;->lossPowerTime:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 81
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/uhf/base/UHFManager;->getLossPower(I)I

    move-result p1

    if-lez p1, :cond_5

    .line 83
    iget-object v0, p0, Lcom/uhf/setting/TestFragment;->lossPower:Landroid/widget/EditText;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 84
    invoke-direct {p0, v1}, Lcom/uhf/setting/TestFragment;->setResult_New(I)V

    goto :goto_1

    .line 85
    :cond_5
    invoke-direct {p0, v2}, Lcom/uhf/setting/TestFragment;->setResult_New(I)V

    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f090004 -> :sswitch_4
        0x7f090009 -> :sswitch_3
        0x7f09000a -> :sswitch_2
        0x7f09000c -> :sswitch_1
        0x7f09000d -> :sswitch_0
    .end sparse-switch
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c002b

    const/4 v0, 0x0

    .line 34
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 39
    invoke-super {p0, p1, p2}, Lcom/uhf/event/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const-string p2, "onViewCreated"

    .line 40
    invoke-static {p2}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 41
    invoke-direct {p0, p1}, Lcom/uhf/setting/TestFragment;->initView(Landroid/view/View;)V

    return-void
.end method
