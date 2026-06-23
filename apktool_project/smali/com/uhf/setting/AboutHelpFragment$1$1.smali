.class Lcom/uhf/setting/AboutHelpFragment$1$1;
.super Ljava/lang/Object;
.source "AboutHelpFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/setting/AboutHelpFragment$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/uhf/setting/AboutHelpFragment$1;


# direct methods
.method constructor <init>(Lcom/uhf/setting/AboutHelpFragment$1;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/uhf/setting/AboutHelpFragment$1$1;->this$1:Lcom/uhf/setting/AboutHelpFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 134
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment$1$1;->this$1:Lcom/uhf/setting/AboutHelpFragment$1;

    iget-object v0, v0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    iget-boolean v0, v0, Lcom/uhf/setting/AboutHelpFragment;->value:Z

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x3e8

    .line 135
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 136
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->getRFIDProtocolStandard()I

    .line 137
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment$1$1;->this$1:Lcom/uhf/setting/AboutHelpFragment$1;

    iget-object v0, v0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {v0}, Lcom/uhf/setting/AboutHelpFragment;->access$200(Lcom/uhf/setting/AboutHelpFragment;)V

    .line 138
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment$1$1;->this$1:Lcom/uhf/setting/AboutHelpFragment$1;

    iget-object v0, v0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {v0}, Lcom/uhf/setting/AboutHelpFragment;->access$300(Lcom/uhf/setting/AboutHelpFragment;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/uhf/setting/AboutHelpFragment$1$1;->this$1:Lcom/uhf/setting/AboutHelpFragment$1;

    iget-object v2, v2, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    const v3, 0x7f0f0058

    invoke-virtual {v2, v3}, Lcom/uhf/setting/AboutHelpFragment;->getString(I)Ljava/lang/String;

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

    .line 139
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment$1$1;->this$1:Lcom/uhf/setting/AboutHelpFragment$1;

    iget-object v0, v0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {v0}, Lcom/uhf/setting/AboutHelpFragment;->access$400(Lcom/uhf/setting/AboutHelpFragment;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/uhf/setting/AboutHelpFragment$1$1;->this$1:Lcom/uhf/setting/AboutHelpFragment$1;

    iget-object v2, v2, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    const v3, 0x7f0f0041

    invoke-virtual {v2, v3}, Lcom/uhf/setting/AboutHelpFragment;->getString(I)Ljava/lang/String;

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

    .line 141
    :cond_0
    invoke-static {}, Lcom/uhf/util/MUtil;->cancleDialog()V

    .line 142
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment$1$1;->this$1:Lcom/uhf/setting/AboutHelpFragment$1;

    iget-object v0, v0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    iget-boolean v0, v0, Lcom/uhf/setting/AboutHelpFragment;->value:Z

    if-eqz v0, :cond_1

    const v0, 0x7f0f0045

    goto :goto_0

    :cond_1
    const v0, 0x7f0f0044

    :goto_0
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    .line 143
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment$1$1;->this$1:Lcom/uhf/setting/AboutHelpFragment$1;

    iget-object v0, v0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {v0}, Lcom/uhf/setting/AboutHelpFragment;->access$500(Lcom/uhf/setting/AboutHelpFragment;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method
