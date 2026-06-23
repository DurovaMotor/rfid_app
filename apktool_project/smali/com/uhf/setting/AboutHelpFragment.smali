.class public Lcom/uhf/setting/AboutHelpFragment;
.super Lcom/uhf/event/BaseFragment;
.source "AboutHelpFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private adialog:Landroid/app/AlertDialog;

.field private baud_tv:Landroid/widget/TextView;

.field private be_seleted_ver:Landroid/widget/TextView;

.field private currentBinName:Ljava/lang/String;

.field private fm_update:Landroid/widget/Button;

.field private fm_ver:Landroid/widget/TextView;

.field private hw_ver:Landroid/widget/TextView;

.field private sdcardpath:Ljava/lang/String;

.field private slrModuleType:Landroid/widget/TextView;

.field private sw_ver:Landroid/widget/TextView;

.field value:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Lcom/uhf/event/BaseFragment;-><init>()V

    .line 109
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->sdcardpath:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/uhf/setting/AboutHelpFragment;)Ljava/lang/String;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/uhf/setting/AboutHelpFragment;->sdcardpath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/uhf/setting/AboutHelpFragment;)Ljava/lang/String;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/uhf/setting/AboutHelpFragment;->currentBinName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$102(Lcom/uhf/setting/AboutHelpFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/uhf/setting/AboutHelpFragment;->currentBinName:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Lcom/uhf/setting/AboutHelpFragment;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/uhf/setting/AboutHelpFragment;->updateUI()V

    return-void
.end method

.method static synthetic access$300(Lcom/uhf/setting/AboutHelpFragment;)Landroid/widget/TextView;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/uhf/setting/AboutHelpFragment;->hw_ver:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/uhf/setting/AboutHelpFragment;)Landroid/widget/TextView;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/uhf/setting/AboutHelpFragment;->fm_ver:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$500(Lcom/uhf/setting/AboutHelpFragment;)Landroid/widget/Button;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/uhf/setting/AboutHelpFragment;->fm_update:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$600(Lcom/uhf/setting/AboutHelpFragment;)Landroid/widget/TextView;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/uhf/setting/AboutHelpFragment;->be_seleted_ver:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/uhf/setting/AboutHelpFragment;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/uhf/setting/AboutHelpFragment;->cancleDialog()V

    return-void
.end method

.method private cancleDialog()V
    .locals 1

    .line 217
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->adialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    .line 218
    invoke-virtual {v0}, Landroid/app/AlertDialog;->cancel()V

    const/4 v0, 0x0

    .line 219
    iput-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->adialog:Landroid/app/AlertDialog;

    :cond_0
    return-void
.end method

.method private getBinFileName()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 170
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 171
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/uhf/setting/AboutHelpFragment;->sdcardpath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 172
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sdcardpath = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/uhf/setting/AboutHelpFragment;->sdcardpath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 173
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 174
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " size = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    if-nez v1, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    if-eqz v1, :cond_3

    .line 176
    array-length v2, v1

    :goto_1
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 177
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 178
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " currentFile = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    const-string v5, ".bin"

    .line 179
    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, ".mdfw"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, ".MDFW"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 180
    :cond_1
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-object v0
.end method

.method private showDiaog()V
    .locals 5

    .line 191
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->adialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    .line 192
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/uhf/setting/AboutHelpFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->adialog:Landroid/app/AlertDialog;

    const v1, 0x7f0f008f

    .line 193
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setTitle(I)V

    .line 194
    invoke-direct {p0}, Lcom/uhf/setting/AboutHelpFragment;->getBinFileName()Ljava/util/List;

    move-result-object v0

    .line 195
    new-instance v1, Landroid/widget/ListView;

    invoke-virtual {p0}, Lcom/uhf/setting/AboutHelpFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 196
    new-instance v2, Lcom/uhf/setting/AboutHelpFragment$2;

    invoke-direct {v2, p0}, Lcom/uhf/setting/AboutHelpFragment$2;-><init>(Lcom/uhf/setting/AboutHelpFragment;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 207
    new-instance v2, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/uhf/setting/AboutHelpFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x1090003

    invoke-direct {v2, v3, v4, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 208
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->adialog:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 210
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->adialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto :goto_0

    .line 212
    :cond_0
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    :goto_0
    return-void
.end method

.method private updateUI()V
    .locals 5

    .line 99
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->sw_ver:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f0f00a8

    invoke-virtual {p0, v2}, Lcom/uhf/setting/AboutHelpFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "1.2.535"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 100
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->hw_ver:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f0f0058

    invoke-virtual {p0, v2}, Lcom/uhf/setting/AboutHelpFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/base/UHFManager;->hardwareVerGet()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->fm_ver:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f0f0041

    invoke-virtual {p0, v2}, Lcom/uhf/setting/AboutHelpFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/base/UHFManager;->firmwareVerGet()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->slrModuleType:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f0f00a6

    invoke-virtual {p0, v2}, Lcom/uhf/setting/AboutHelpFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/base/UHFManager;->getUHFModuleType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->baud_tv:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f0f0077

    invoke-virtual {p0, v2}, Lcom/uhf/setting/AboutHelpFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v2

    const-string v3, "baud"

    const-string v4, "115200"

    invoke-virtual {v2, v3, v4}, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 115
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 153
    :sswitch_0
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object p1

    const-string v0, "uhfModule"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;Ljava/lang/String;)Z

    .line 154
    invoke-static {}, Lcom/uhf/base/UHFManager;->clearConfigInfo()V

    .line 155
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/uhf/setting/AboutHelpFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/uhf/uhfdemo/SelectActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/uhf/setting/AboutHelpFragment;->startActivity(Landroid/content/Intent;)V

    .line 156
    invoke-virtual {p0}, Lcom/uhf/setting/AboutHelpFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->finish()V

    goto :goto_0

    .line 159
    :sswitch_1
    invoke-virtual {p0}, Lcom/uhf/setting/AboutHelpFragment;->onSelectBaudEvent()V

    goto :goto_0

    :sswitch_2
    const p1, 0x7f0f0046

    .line 117
    invoke-virtual {p0, p1}, Lcom/uhf/setting/AboutHelpFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/uhf/setting/AboutHelpFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/uhf/util/MUtil;->showProgressDialog(Ljava/lang/String;Landroid/content/Context;)V

    .line 119
    invoke-static {}, Lcom/uhf/util/ThreadUtil;->getInstance()Lcom/uhf/util/ThreadUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/util/ThreadUtil;->getExService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/uhf/setting/AboutHelpFragment$1;

    invoke-direct {v0, p0}, Lcom/uhf/setting/AboutHelpFragment$1;-><init>(Lcom/uhf/setting/AboutHelpFragment;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 150
    :sswitch_3
    invoke-direct {p0}, Lcom/uhf/setting/AboutHelpFragment;->showDiaog()V

    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f09006d -> :sswitch_3
        0x7f0900ad -> :sswitch_2
        0x7f090149 -> :sswitch_1
        0x7f09014a -> :sswitch_0
    .end sparse-switch
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0021

    const/4 v0, 0x0

    .line 60
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onSelectBaudEvent()V
    .locals 4

    .line 224
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/uhf/setting/AboutHelpFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 225
    invoke-virtual {p0}, Lcom/uhf/setting/AboutHelpFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0f008e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 226
    invoke-virtual {p0}, Lcom/uhf/setting/AboutHelpFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f030002

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 229
    new-instance v2, Lcom/uhf/setting/AboutHelpFragment$3;

    invoke-direct {v2, p0}, Lcom/uhf/setting/AboutHelpFragment$3;-><init>(Lcom/uhf/setting/AboutHelpFragment;)V

    const/4 v3, -0x1

    invoke-virtual {v0, v1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 238
    invoke-virtual {p0}, Lcom/uhf/setting/AboutHelpFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0f0039

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/uhf/setting/AboutHelpFragment$4;

    invoke-direct {v2, p0}, Lcom/uhf/setting/AboutHelpFragment$4;-><init>(Lcom/uhf/setting/AboutHelpFragment;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 244
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 4

    .line 65
    invoke-super {p0, p1, p2}, Lcom/uhf/event/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x7f090148

    .line 66
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/uhf/setting/AboutHelpFragment;->sw_ver:Landroid/widget/TextView;

    const p2, 0x7f0900c6

    .line 67
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/uhf/setting/AboutHelpFragment;->hw_ver:Landroid/widget/TextView;

    const p2, 0x7f0900ae

    .line 68
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/uhf/setting/AboutHelpFragment;->fm_ver:Landroid/widget/TextView;

    const p2, 0x7f090131

    .line 69
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/uhf/setting/AboutHelpFragment;->slrModuleType:Landroid/widget/TextView;

    const p2, 0x7f09006b

    .line 70
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/uhf/setting/AboutHelpFragment;->be_seleted_ver:Landroid/widget/TextView;

    const p2, 0x7f0900ad

    .line 71
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/uhf/setting/AboutHelpFragment;->fm_update:Landroid/widget/Button;

    .line 72
    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f09014a

    .line 73
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    sget-object p2, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v0

    if-ne p2, v0, :cond_0

    .line 75
    iget-object p2, p0, Lcom/uhf/setting/AboutHelpFragment;->be_seleted_ver:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 76
    iget-object p2, p0, Lcom/uhf/setting/AboutHelpFragment;->fm_update:Landroid/widget/Button;

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 77
    iget-object p2, p0, Lcom/uhf/setting/AboutHelpFragment;->slrModuleType:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    const p2, 0x7f090149

    .line 79
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09006a

    .line 81
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->baud_tv:Landroid/widget/TextView;

    .line 82
    sget-object v0, Lcom/uhf/base/UHFModuleType;->GX_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v1

    const v2, 0x7f09006d

    const/16 v3, 0x8

    if-ne v0, v1, :cond_1

    .line 83
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->be_seleted_ver:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 84
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->fm_update:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 85
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 87
    :cond_1
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->isZhuYanCustom:Z

    if-eqz v0, :cond_2

    .line 88
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->slrModuleType:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 90
    :cond_2
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    invoke-direct {p0}, Lcom/uhf/setting/AboutHelpFragment;->updateUI()V

    .line 92
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->isChangeBaud:Z

    if-nez v0, :cond_3

    .line 93
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment;->baud_tv:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 94
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    return-void
.end method
