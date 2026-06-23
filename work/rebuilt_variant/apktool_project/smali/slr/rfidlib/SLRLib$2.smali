.class Lslr/rfidlib/SLRLib$2;
.super Ljava/lang/Object;
.source "SLRLib.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lslr/rfidlib/SLRLib;->startInventoryTag()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lslr/rfidlib/SLRLib;


# direct methods
.method constructor <init>(Lslr/rfidlib/SLRLib;)V
    .locals 0

    .line 670
    iput-object p1, p0, Lslr/rfidlib/SLRLib$2;->this$0:Lslr/rfidlib/SLRLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 678
    :cond_0
    :goto_0
    iget-object v0, p0, Lslr/rfidlib/SLRLib$2;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v0}, Lslr/rfidlib/SLRLib;->access$200(Lslr/rfidlib/SLRLib;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput v2, v1, v2

    .line 690
    iget-object v3, p0, Lslr/rfidlib/SLRLib$2;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v3}, Lslr/rfidlib/SLRLib;->access$300(Lslr/rfidlib/SLRLib;)Lcom/uhf/api/cls/Reader;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/uhf/api/cls/Reader;->AsyncGetTagCount([I)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 691
    aget v3, v1, v2

    if-lez v3, :cond_0

    .line 692
    iget-object v3, p0, Lslr/rfidlib/SLRLib$2;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v3}, Lslr/rfidlib/SLRLib;->access$400(Lslr/rfidlib/SLRLib;)Ljava/util/concurrent/locks/Lock;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->lock()V

    move v3, v2

    .line 693
    :goto_1
    aget v4, v1, v2

    if-ge v3, v4, :cond_5

    .line 694
    new-instance v4, Lcom/uhf/api/cls/Reader$TAGINFO;

    iget-object v5, p0, Lslr/rfidlib/SLRLib$2;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v5}, Lslr/rfidlib/SLRLib;->access$300(Lslr/rfidlib/SLRLib;)Lcom/uhf/api/cls/Reader;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v4, v5}, Lcom/uhf/api/cls/Reader$TAGINFO;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 695
    iget-object v5, p0, Lslr/rfidlib/SLRLib$2;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v5}, Lslr/rfidlib/SLRLib;->access$300(Lslr/rfidlib/SLRLib;)Lcom/uhf/api/cls/Reader;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/uhf/api/cls/Reader;->AsyncGetNextTag(Lcom/uhf/api/cls/Reader$TAGINFO;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v5

    .line 696
    sget-object v6, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v5, v6, :cond_5

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/String;

    .line 698
    iget-object v6, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    invoke-static {v6}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v0

    .line 699
    iget-object v6, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededData:[B

    invoke-static {v6}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v2

    .line 700
    iget v4, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->RSSI:I

    .line 701
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x2

    aput-object v4, v5, v6

    .line 702
    aget-object v4, v5, v0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v7, 0x100

    if-ne v4, v7, :cond_1

    .line 703
    aget-object v4, v5, v0

    const/16 v7, 0x18

    invoke-virtual {v4, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v5, v0

    .line 705
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v7, v5, v2

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ","

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v5, v0

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v5, v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 706
    iget-object v6, p0, Lslr/rfidlib/SLRLib$2;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v6}, Lslr/rfidlib/SLRLib;->access$500(Lslr/rfidlib/SLRLib;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/16 v7, 0x1388

    if-le v6, v7, :cond_2

    .line 707
    iget-object v6, p0, Lslr/rfidlib/SLRLib$2;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v6}, Lslr/rfidlib/SLRLib;->access$500(Lslr/rfidlib/SLRLib;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 709
    :cond_2
    iget-object v6, p0, Lslr/rfidlib/SLRLib$2;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v6}, Lslr/rfidlib/SLRLib;->access$600(Lslr/rfidlib/SLRLib;)I

    move-result v6

    if-eqz v6, :cond_3

    .line 710
    aget-object v5, v5, v2

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 711
    iget-object v5, p0, Lslr/rfidlib/SLRLib$2;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v5}, Lslr/rfidlib/SLRLib;->access$500(Lslr/rfidlib/SLRLib;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 714
    :cond_3
    iget-object v5, p0, Lslr/rfidlib/SLRLib$2;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v5}, Lslr/rfidlib/SLRLib;->access$500(Lslr/rfidlib/SLRLib;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 715
    :cond_4
    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "AsyncGetNextTag: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "UHFSDK"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    .line 720
    :cond_5
    iget-object v0, p0, Lslr/rfidlib/SLRLib$2;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v0}, Lslr/rfidlib/SLRLib;->access$400(Lslr/rfidlib/SLRLib;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto/16 :goto_0

    :cond_6
    return-void
.end method
