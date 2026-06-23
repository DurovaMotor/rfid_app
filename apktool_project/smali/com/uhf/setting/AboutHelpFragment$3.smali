.class Lcom/uhf/setting/AboutHelpFragment$3;
.super Ljava/lang/Object;
.source "AboutHelpFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/setting/AboutHelpFragment;->onSelectBaudEvent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/setting/AboutHelpFragment;


# direct methods
.method constructor <init>(Lcom/uhf/setting/AboutHelpFragment;)V
    .locals 0

    .line 229
    iput-object p1, p0, Lcom/uhf/setting/AboutHelpFragment$3;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 232
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object p1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    const-string v1, "921600"

    goto :goto_0

    :cond_0
    const-string v1, "115200"

    :goto_0
    const-string v2, "baud"

    invoke-virtual {p1, v2, v1}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;Ljava/lang/String;)Z

    .line 233
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    if-ne p2, v0, :cond_1

    const p2, 0xe1000

    goto :goto_1

    :cond_1
    const p2, 0x1c200

    :goto_1
    invoke-virtual {p1, p2}, Lcom/uhf/base/UHFManager;->setBaud(I)Z

    .line 234
    iget-object p1, p0, Lcom/uhf/setting/AboutHelpFragment$3;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    const p2, 0x7f0f005b

    invoke-virtual {p1, p2}, Lcom/uhf/setting/AboutHelpFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    return-void
.end method
