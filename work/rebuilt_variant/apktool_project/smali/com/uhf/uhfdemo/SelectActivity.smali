.class public Lcom/uhf/uhfdemo/SelectActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SelectActivity.java"


# instance fields
.field private gxModule:Landroid/widget/Button;

.field private mkv:Lcom/tencent/mmkv/MMKV;

.field private rmModule:Landroid/widget/Button;

.field private slrModule:Landroid/widget/Button;

.field private umModule:Landroid/widget/Button;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/uhf/uhfdemo/SelectActivity;)Lcom/tencent/mmkv/MMKV;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/uhf/uhfdemo/SelectActivity;->mkv:Lcom/tencent/mmkv/MMKV;

    return-object p0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 62
    sget-object v0, Lcom/uhf/base/UHFModuleType;->UM_MODULE:Lcom/uhf/base/UHFModuleType;

    .line 63
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 65
    :sswitch_0
    sget-object v0, Lcom/uhf/base/UHFModuleType;->UM_MODULE:Lcom/uhf/base/UHFModuleType;

    goto :goto_0

    .line 68
    :sswitch_1
    sget-object v0, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    goto :goto_0

    .line 71
    :sswitch_2
    sget-object v0, Lcom/uhf/base/UHFModuleType;->RM_MODULE:Lcom/uhf/base/UHFModuleType;

    goto :goto_0

    .line 74
    :sswitch_3
    sget-object v0, Lcom/uhf/base/UHFModuleType;->GX_MODULE:Lcom/uhf/base/UHFModuleType;

    .line 79
    :goto_0
    iget-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity;->mkv:Lcom/tencent/mmkv/MMKV;

    invoke-virtual {v0}, Lcom/uhf/base/UHFModuleType;->name()Ljava/lang/String;

    move-result-object v1

    const-string v2, "uhfModule"

    invoke-virtual {p1, v2, v1}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;Ljava/lang/String;)Z

    .line 80
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-static {v0}, Lcom/uhf/base/UHFManager;->getUHFImplSigleInstance(Lcom/uhf/base/UHFModuleType;)Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/uhf/uhfdemo/MyApp;->setUhfMangerImpl(Lcom/uhf/base/UHFManager;)V

    .line 81
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/uhf/uhfdemo/MainActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/uhf/uhfdemo/SelectActivity;->startActivity(Landroid/content/Intent;)V

    .line 82
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/SelectActivity;->finish()V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f0900c3 -> :sswitch_3
        0x7f0900ff -> :sswitch_2
        0x7f090130 -> :sswitch_1
        0x7f090172 -> :sswitch_0
    .end sparse-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 33
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001e

    .line 34
    invoke-virtual {p0, p1}, Lcom/uhf/uhfdemo/SelectActivity;->setContentView(I)V

    .line 35
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object p1

    iput-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity;->mkv:Lcom/tencent/mmkv/MMKV;

    const p1, 0x7f090172

    .line 36
    invoke-virtual {p0, p1}, Lcom/uhf/uhfdemo/SelectActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity;->umModule:Landroid/widget/Button;

    const p1, 0x7f090130

    .line 37
    invoke-virtual {p0, p1}, Lcom/uhf/uhfdemo/SelectActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity;->slrModule:Landroid/widget/Button;

    const p1, 0x7f0900ff

    .line 38
    invoke-virtual {p0, p1}, Lcom/uhf/uhfdemo/SelectActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity;->rmModule:Landroid/widget/Button;

    const p1, 0x7f0900c3

    .line 39
    invoke-virtual {p0, p1}, Lcom/uhf/uhfdemo/SelectActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity;->gxModule:Landroid/widget/Button;

    .line 40
    iget-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity;->mkv:Lcom/tencent/mmkv/MMKV;

    const-string v0, ""

    const-string v1, "uhfModule"

    invoke-virtual {p1, v1, v0}, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 41
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "moduleType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 43
    iget-object v1, p0, Lcom/uhf/uhfdemo/SelectActivity;->mkv:Lcom/tencent/mmkv/MMKV;

    const-string v2, "baud"

    invoke-virtual {v1, v2, v0}, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 45
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 46
    iget-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity;->umModule:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 47
    iget-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity;->slrModule:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 48
    iget-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity;->rmModule:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 49
    iget-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity;->gxModule:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 50
    sget-boolean p1, Lcom/uhf/uhfdemo/MyApp;->isChangeBaud:Z

    if-eqz p1, :cond_1

    .line 51
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 52
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/SelectActivity;->onSelectBaudEvent()V

    goto :goto_0

    .line 55
    :cond_0
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-static {p1}, Lcom/uhf/base/UHFModuleType;->valueOf(Ljava/lang/String;)Lcom/uhf/base/UHFModuleType;

    move-result-object p1

    invoke-static {p1}, Lcom/uhf/base/UHFManager;->getUHFImplSigleInstance(Lcom/uhf/base/UHFModuleType;)Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/uhf/uhfdemo/MyApp;->setUhfMangerImpl(Lcom/uhf/base/UHFManager;)V

    .line 56
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/uhf/uhfdemo/MainActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/uhf/uhfdemo/SelectActivity;->startActivity(Landroid/content/Intent;)V

    .line 57
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/SelectActivity;->finish()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onSelectBaudEvent()V
    .locals 4

    .line 86
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 87
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/SelectActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0f008e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 88
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/SelectActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f030002

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 91
    new-instance v2, Lcom/uhf/uhfdemo/SelectActivity$1;

    invoke-direct {v2, p0}, Lcom/uhf/uhfdemo/SelectActivity$1;-><init>(Lcom/uhf/uhfdemo/SelectActivity;)V

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 98
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/SelectActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0f0039

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/uhf/uhfdemo/SelectActivity$2;

    invoke-direct {v2, p0}, Lcom/uhf/uhfdemo/SelectActivity$2;-><init>(Lcom/uhf/uhfdemo/SelectActivity;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 104
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method
