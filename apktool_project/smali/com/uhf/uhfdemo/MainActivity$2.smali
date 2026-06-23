.class Lcom/uhf/uhfdemo/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/MainActivity;->judgeModuleTypeAndRefreshUI(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/MainActivity;

.field final synthetic val$isShowInventoryPage:Z

.field final synthetic val$isShowSearchPage:Z


# direct methods
.method constructor <init>(Lcom/uhf/uhfdemo/MainActivity;ZZ)V
    .locals 0

    .line 394
    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$2;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    iput-boolean p2, p0, Lcom/uhf/uhfdemo/MainActivity$2;->val$isShowSearchPage:Z

    iput-boolean p3, p0, Lcom/uhf/uhfdemo/MainActivity$2;->val$isShowInventoryPage:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 397
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity$2;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v0}, Lcom/uhf/uhfdemo/MainActivity;->access$900(Lcom/uhf/uhfdemo/MainActivity;)Landroid/widget/ImageView;

    move-result-object v0

    iget-boolean v1, p0, Lcom/uhf/uhfdemo/MainActivity$2;->val$isShowSearchPage:Z

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 398
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity$2;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v0}, Lcom/uhf/uhfdemo/MainActivity;->access$1000(Lcom/uhf/uhfdemo/MainActivity;)Landroid/widget/ImageView;

    move-result-object v0

    iget-boolean v1, p0, Lcom/uhf/uhfdemo/MainActivity$2;->val$isShowInventoryPage:Z

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 399
    invoke-static {}, Lcom/uhf/util/MUtil;->cancleDialog()V

    .line 400
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity$2;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v0}, Lcom/uhf/uhfdemo/MainActivity;->access$700(Lcom/uhf/uhfdemo/MainActivity;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity$2;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v0}, Lcom/uhf/uhfdemo/MainActivity;->access$700(Lcom/uhf/uhfdemo/MainActivity;)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/uhf/event/BaseFragment;

    if-eqz v0, :cond_2

    .line 401
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity$2;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v0}, Lcom/uhf/uhfdemo/MainActivity;->access$700(Lcom/uhf/uhfdemo/MainActivity;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/uhf/event/BaseFragment;

    invoke-virtual {v0}, Lcom/uhf/event/BaseFragment;->refreshUI()V

    :cond_2
    return-void
.end method
