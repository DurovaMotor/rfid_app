.class Lcom/uhf/setting/LockTagFragment$2;
.super Ljava/lang/Object;
.source "LockTagFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/setting/LockTagFragment;->updateUI(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/setting/LockTagFragment;

.field final synthetic val$epc:Ljava/lang/String;

.field final synthetic val$num:I


# direct methods
.method constructor <init>(Lcom/uhf/setting/LockTagFragment;ILjava/lang/String;)V
    .locals 0

    .line 309
    iput-object p1, p0, Lcom/uhf/setting/LockTagFragment$2;->this$0:Lcom/uhf/setting/LockTagFragment;

    iput p2, p0, Lcom/uhf/setting/LockTagFragment$2;->val$num:I

    iput-object p3, p0, Lcom/uhf/setting/LockTagFragment$2;->val$epc:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 312
    iget v0, p0, Lcom/uhf/setting/LockTagFragment$2;->val$num:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 313
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment$2;->val$epc:Ljava/lang/String;

    .line 314
    iget-object v1, p0, Lcom/uhf/setting/LockTagFragment$2;->this$0:Lcom/uhf/setting/LockTagFragment;

    invoke-static {v1}, Lcom/uhf/setting/LockTagFragment;->access$200(Lcom/uhf/setting/LockTagFragment;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 315
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment$2;->this$0:Lcom/uhf/setting/LockTagFragment;

    invoke-static {v0}, Lcom/uhf/setting/LockTagFragment;->access$300(Lcom/uhf/setting/LockTagFragment;)Lcom/uhf/util/LockDataAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/util/LockDataAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
