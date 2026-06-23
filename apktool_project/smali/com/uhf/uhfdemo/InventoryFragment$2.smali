.class Lcom/uhf/uhfdemo/InventoryFragment$2;
.super Ljava/lang/Object;
.source "InventoryFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/InventoryFragment;->updateUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/InventoryFragment;

.field final synthetic val$epc:Ljava/lang/String;

.field final synthetic val$num:I

.field final synthetic val$tid:Ljava/lang/String;

.field final synthetic val$type:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/uhf/uhfdemo/InventoryFragment;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    iput p2, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->val$num:I

    iput-object p3, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->val$tid:Ljava/lang/String;

    iput-object p4, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->val$type:Ljava/lang/String;

    iput-object p5, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->val$epc:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 188
    iget v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->val$num:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 189
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$200(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->val$tid:Ljava/lang/String;

    iget v2, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->val$num:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 191
    :cond_0
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$200(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/util/Map;

    move-result-object v0

    iget-object v2, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->val$tid:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$300(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->val$tid:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 193
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$400(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->val$type:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$500(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->val$epc:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 197
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 200
    iget-object v2, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/InventoryFragment;->access$800(Lcom/uhf/uhfdemo/InventoryFragment;)J

    move-result-wide v3

    sub-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lcom/uhf/uhfdemo/InventoryFragment;->access$702(Lcom/uhf/uhfdemo/InventoryFragment;J)J

    move-result-wide v0

    invoke-static {v2, v0, v1}, Lcom/uhf/uhfdemo/InventoryFragment;->access$602(Lcom/uhf/uhfdemo/InventoryFragment;J)J

    .line 203
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$1000(Lcom/uhf/uhfdemo/InventoryFragment;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/InventoryFragment;->access$900(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/InventoryFragment;->access$700(Lcom/uhf/uhfdemo/InventoryFragment;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$1200(Lcom/uhf/uhfdemo/InventoryFragment;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/InventoryFragment;->access$1100(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/InventoryFragment;->access$200(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$2;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$1300(Lcom/uhf/uhfdemo/InventoryFragment;)Lcom/uhf/util/InventoryAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/util/InventoryAdapter;->notifyDataSetChanged()V

    return-void
.end method
