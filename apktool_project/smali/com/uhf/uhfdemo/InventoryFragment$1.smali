.class Lcom/uhf/uhfdemo/InventoryFragment$1;
.super Ljava/lang/Object;
.source "InventoryFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/InventoryFragment;->postInventoryRate(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/InventoryFragment;

.field final synthetic val$rate:J


# direct methods
.method constructor <init>(Lcom/uhf/uhfdemo/InventoryFragment;J)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/uhf/uhfdemo/InventoryFragment$1;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    iput-wide p2, p0, Lcom/uhf/uhfdemo/InventoryFragment$1;->val$rate:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 169
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$1;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$100(Lcom/uhf/uhfdemo/InventoryFragment;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v2, p0, Lcom/uhf/uhfdemo/InventoryFragment$1;->val$rate:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/uhf/uhfdemo/InventoryFragment$1;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/InventoryFragment;->access$000(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
