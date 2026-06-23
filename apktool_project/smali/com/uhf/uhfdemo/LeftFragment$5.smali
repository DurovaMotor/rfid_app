.class Lcom/uhf/uhfdemo/LeftFragment$5;
.super Ljava/lang/Object;
.source "LeftFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/LeftFragment;->updateUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/LeftFragment;

.field final synthetic val$epc:Ljava/lang/String;

.field final synthetic val$readNumberss:I

.field final synthetic val$rfu:Ljava/lang/String;

.field final synthetic val$rssi:Ljava/lang/String;

.field final synthetic val$tid:Ljava/lang/String;

.field final synthetic val$usr:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/uhf/uhfdemo/LeftFragment;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 442
    iput-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    iput-object p2, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$tid:Ljava/lang/String;

    iput-object p3, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$epc:Ljava/lang/String;

    iput p4, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$readNumberss:I

    iput-object p5, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$rssi:Ljava/lang/String;

    iput-object p6, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$usr:Ljava/lang/String;

    iput-object p7, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$rfu:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 445
    sget v0, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    sget v0, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    sget v0, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    const/4 v2, 0x4

    if-eq v0, v2, :cond_1

    sget v0, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    const/4 v2, 0x5

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$epc:Ljava/lang/String;

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$tid:Ljava/lang/String;

    .line 446
    :goto_1
    iget v2, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$readNumberss:I

    if-le v2, v1, :cond_2

    .line 449
    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v1}, Lcom/uhf/uhfdemo/LeftFragment;->access$500(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/Map;

    move-result-object v1

    iget v2, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$readNumberss:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v1}, Lcom/uhf/uhfdemo/LeftFragment;->access$700(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/LeftFragment;->access$600(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 451
    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v1}, Lcom/uhf/uhfdemo/LeftFragment;->access$700(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/LeftFragment;->access$600(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$rssi:Ljava/lang/String;

    invoke-interface {v1, v0, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_4

    .line 453
    :cond_2
    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/LeftFragment;->access$500(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 454
    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v1}, Lcom/uhf/uhfdemo/LeftFragment;->access$600(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 455
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/LeftFragment;->access$800(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;

    move-result-object v0

    sget v1, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    if-gtz v1, :cond_3

    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$tid:Ljava/lang/String;

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$epc:Ljava/lang/String;

    :goto_2
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 456
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/LeftFragment;->access$900(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$usr:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 457
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/LeftFragment;->access$1000(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$rfu:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 458
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/LeftFragment;->access$700(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$rssi:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 459
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->isShangHaiTaoPinCustom:Z

    if-eqz v0, :cond_4

    .line 460
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/LeftFragment;->access$1100(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$epc:Ljava/lang/String;

    invoke-static {v1}, Lcom/uhf/util/DataConversionUtils;->Decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 462
    :cond_4
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/LeftFragment;->access$1100(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 463
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$tid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " epc = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$epc:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " usr = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$usr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " rfu = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->val$rfu:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 466
    :goto_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 469
    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/LeftFragment;->access$1400(Lcom/uhf/uhfdemo/LeftFragment;)J

    move-result-wide v3

    sub-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lcom/uhf/uhfdemo/LeftFragment;->access$1302(Lcom/uhf/uhfdemo/LeftFragment;J)J

    move-result-wide v0

    invoke-static {v2, v0, v1}, Lcom/uhf/uhfdemo/LeftFragment;->access$1202(Lcom/uhf/uhfdemo/LeftFragment;J)J

    .line 472
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/LeftFragment;->access$1600(Lcom/uhf/uhfdemo/LeftFragment;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/LeftFragment;->access$1500(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/LeftFragment;->access$1300(Lcom/uhf/uhfdemo/LeftFragment;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 475
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/LeftFragment;->access$1800(Lcom/uhf/uhfdemo/LeftFragment;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/LeftFragment;->access$1700(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v2}, Lcom/uhf/uhfdemo/LeftFragment;->access$500(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 476
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/LeftFragment;->access$1900(Lcom/uhf/uhfdemo/LeftFragment;)Lcom/uhf/util/DataAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/util/DataAdapter;->notifyDataSetChanged()V

    .line 477
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$5;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/LeftFragment;->access$2000(Lcom/uhf/uhfdemo/LeftFragment;)J

    return-void
.end method
