.class public final Lcom/uhf/util/MUtil;
.super Ljava/lang/Object;
.source "MUtil.java"


# static fields
.field private static atdialog:Landroidx/appcompat/app/AlertDialog;

.field private static dialog:Landroid/app/ProgressDialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static byteToHex([B)Ljava/lang/String;
    .locals 5

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 76
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 77
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    .line 79
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 81
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static cancelWaringDialog()V
    .locals 1

    .line 61
    sget-object v0, Lcom/uhf/util/MUtil;->atdialog:Landroidx/appcompat/app/AlertDialog;

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->cancel()V

    const/4 v0, 0x0

    .line 63
    sput-object v0, Lcom/uhf/util/MUtil;->atdialog:Landroidx/appcompat/app/AlertDialog;

    :cond_0
    return-void
.end method

.method public static cancleDialog()V
    .locals 1

    .line 41
    sget-object v0, Lcom/uhf/util/MUtil;->dialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    .line 42
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->cancel()V

    const/4 v0, 0x0

    .line 43
    sput-object v0, Lcom/uhf/util/MUtil;->dialog:Landroid/app/ProgressDialog;

    :cond_0
    return-void
.end method

.method public static hexToByte(Ljava/lang/String;)[B
    .locals 8

    .line 93
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 94
    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x1

    add-int/lit8 v5, v4, 0x1

    .line 98
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "0x"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-byte v3, v3

    .line 99
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public static show(I)V
    .locals 2

    .line 25
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static show(Ljava/lang/String;)V
    .locals 2

    .line 21
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static showProgressDialog(Ljava/lang/String;Landroid/content/Context;)V
    .locals 1

    .line 31
    sget-object v0, Lcom/uhf/util/MUtil;->dialog:Landroid/app/ProgressDialog;

    if-nez v0, :cond_0

    .line 32
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/uhf/util/MUtil;->dialog:Landroid/app/ProgressDialog;

    .line 33
    invoke-virtual {v0, p0}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 34
    sget-object p0, Lcom/uhf/util/MUtil;->dialog:Landroid/app/ProgressDialog;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 35
    sget-object p0, Lcom/uhf/util/MUtil;->dialog:Landroid/app/ProgressDialog;

    invoke-virtual {p0, p1}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 36
    sget-object p0, Lcom/uhf/util/MUtil;->dialog:Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Landroid/app/ProgressDialog;->show()V

    :cond_0
    return-void
.end method

.method public static warningDialog(Landroid/content/Context;)V
    .locals 2

    .line 51
    sget-object v0, Lcom/uhf/util/MUtil;->atdialog:Landroidx/appcompat/app/AlertDialog;

    if-nez v0, :cond_0

    .line 52
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    sput-object v0, Lcom/uhf/util/MUtil;->atdialog:Landroidx/appcompat/app/AlertDialog;

    const v1, 0x7f0f007b

    .line 53
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog;->setTitle(I)V

    .line 54
    sget-object v0, Lcom/uhf/util/MUtil;->atdialog:Landroidx/appcompat/app/AlertDialog;

    const v1, 0x7f0f0076

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/appcompat/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 55
    sget-object p0, Lcom/uhf/util/MUtil;->atdialog:Landroidx/appcompat/app/AlertDialog;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AlertDialog;->setCancelable(Z)V

    .line 56
    sget-object p0, Lcom/uhf/util/MUtil;->atdialog:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->show()V

    :cond_0
    return-void
.end method
