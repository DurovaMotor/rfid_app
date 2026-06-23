.class Lslr/rfidlib/SLRLib$7;
.super Ljava/lang/Object;
.source "SLRLib.java"

# interfaces
.implements Lcom/uhf/api/cls/ReadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lslr/rfidlib/SLRLib;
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

    .line 916
    iput-object p1, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public tagRead(Lcom/uhf/api/cls/Reader;[Lcom/uhf/api/cls/Reader$TAGINFO;)V
    .locals 10

    .line 920
    iget-object p1, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {p1}, Lslr/rfidlib/SLRLib;->access$600(Lslr/rfidlib/SLRLib;)I

    move-result p1

    const-string v0, "tagRead: "

    const-string v1, "UHFSDK"

    const/16 v2, 0x1388

    const-string v3, ","

    const/4 v4, 0x0

    if-nez p1, :cond_2

    .line 921
    iget-object p1, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {p1}, Lslr/rfidlib/SLRLib;->access$400(Lslr/rfidlib/SLRLib;)Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->lock()V

    move p1, v4

    .line 922
    :goto_0
    array-length v5, p2

    if-ge p1, v5, :cond_1

    .line 924
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, p2, p1

    iget-object v6, v6, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    invoke-static {v6}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 925
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, p2, p1

    iget v5, v5, Lcom/uhf/api/cls/Reader$TAGINFO;->RSSI:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 927
    iget-object v6, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v6}, Lslr/rfidlib/SLRLib;->access$500(Lslr/rfidlib/SLRLib;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-le v6, v2, :cond_0

    .line 928
    iget-object v6, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v6}, Lslr/rfidlib/SLRLib;->access$500(Lslr/rfidlib/SLRLib;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 930
    :cond_0
    iget-object v6, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v6}, Lslr/rfidlib/SLRLib;->access$500(Lslr/rfidlib/SLRLib;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 931
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 933
    :cond_1
    iget-object p1, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {p1}, Lslr/rfidlib/SLRLib;->access$400(Lslr/rfidlib/SLRLib;)Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto/16 :goto_2

    .line 934
    :cond_2
    iget-object p1, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {p1}, Lslr/rfidlib/SLRLib;->access$600(Lslr/rfidlib/SLRLib;)I

    move-result p1

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eq p1, v6, :cond_3

    iget-object p1, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {p1}, Lslr/rfidlib/SLRLib;->access$600(Lslr/rfidlib/SLRLib;)I

    move-result p1

    if-ne p1, v5, :cond_7

    .line 935
    :cond_3
    iget-object p1, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {p1}, Lslr/rfidlib/SLRLib;->access$400(Lslr/rfidlib/SLRLib;)Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->lock()V

    move p1, v4

    .line 936
    :goto_1
    array-length v6, p2

    if-ge p1, v6, :cond_6

    .line 938
    aget-object v6, p2, p1

    iget-short v6, v6, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    if-lez v6, :cond_5

    .line 939
    aget-object v6, p2, p1

    iget-short v6, v6, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    mul-int/2addr v6, v5

    new-array v6, v6, [C

    .line 940
    iget-object v7, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v7}, Lslr/rfidlib/SLRLib;->access$300(Lslr/rfidlib/SLRLib;)Lcom/uhf/api/cls/Reader;

    move-result-object v7

    aget-object v8, p2, p1

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededData:[B

    aget-object v9, p2, p1

    iget-short v9, v9, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    invoke-virtual {v7, v8, v9, v6}, Lcom/uhf/api/cls/Reader;->Hex2Str([BI[C)V

    .line 942
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v6}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 943
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, p2, p1

    iget-object v6, v6, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    invoke-static {v6}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 944
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, p2, p1

    iget v6, v6, Lcom/uhf/api/cls/Reader$TAGINFO;->RSSI:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 946
    iget-object v7, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v7}, Lslr/rfidlib/SLRLib;->access$500(Lslr/rfidlib/SLRLib;)Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-le v7, v2, :cond_4

    .line 947
    iget-object v7, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v7}, Lslr/rfidlib/SLRLib;->access$500(Lslr/rfidlib/SLRLib;)Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 949
    :cond_4
    iget-object v7, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v7}, Lslr/rfidlib/SLRLib;->access$500(Lslr/rfidlib/SLRLib;)Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 950
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_1

    .line 953
    :cond_6
    iget-object p1, p0, Lslr/rfidlib/SLRLib$7;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {p1}, Lslr/rfidlib/SLRLib;->access$400(Lslr/rfidlib/SLRLib;)Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    :cond_7
    :goto_2
    return-void
.end method
