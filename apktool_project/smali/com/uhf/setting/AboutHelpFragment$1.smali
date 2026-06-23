.class Lcom/uhf/setting/AboutHelpFragment$1;
.super Ljava/lang/Object;
.source "AboutHelpFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/setting/AboutHelpFragment;->onClick(Landroid/view/View;)V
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

    .line 119
    iput-object p1, p0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 124
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    if-nez v0, :cond_0

    .line 125
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {v3}, Lcom/uhf/setting/AboutHelpFragment;->access$000(Lcom/uhf/setting/AboutHelpFragment;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {v3}, Lcom/uhf/setting/AboutHelpFragment;->access$100(Lcom/uhf/setting/AboutHelpFragment;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {v3}, Lcom/uhf/setting/AboutHelpFragment;->access$100(Lcom/uhf/setting/AboutHelpFragment;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/uhf/base/UHFManager;->updateFirmware(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/uhf/setting/AboutHelpFragment;->value:Z

    goto :goto_0

    .line 127
    :cond_0
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {v3}, Lcom/uhf/setting/AboutHelpFragment;->access$000(Lcom/uhf/setting/AboutHelpFragment;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {v3}, Lcom/uhf/setting/AboutHelpFragment;->access$100(Lcom/uhf/setting/AboutHelpFragment;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {v3}, Lcom/uhf/setting/AboutHelpFragment;->access$100(Lcom/uhf/setting/AboutHelpFragment;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/uhf/base/UHFManager;->updateFirmwareRm(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/uhf/setting/AboutHelpFragment;->value:Z

    .line 131
    :goto_0
    iget-object v0, p0, Lcom/uhf/setting/AboutHelpFragment$1;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-virtual {v0}, Lcom/uhf/setting/AboutHelpFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    new-instance v1, Lcom/uhf/setting/AboutHelpFragment$1$1;

    invoke-direct {v1, p0}, Lcom/uhf/setting/AboutHelpFragment$1$1;-><init>(Lcom/uhf/setting/AboutHelpFragment$1;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
