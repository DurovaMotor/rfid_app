.class Lrm/rfidlib/RMLib$1;
.super Ljava/lang/Object;
.source "RMLib.java"

# interfaces
.implements Landroid/rmapi/listener/CallbackListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrm/rfidlib/RMLib;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lrm/rfidlib/RMLib;


# direct methods
.method constructor <init>(Lrm/rfidlib/RMLib;)V
    .locals 0

    .line 890
    iput-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public callback(ZLjava/lang/String;)V
    .locals 11

    .line 893
    iget-object v0, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {v0}, Lrm/rfidlib/RMLib;->access$000(Lrm/rfidlib/RMLib;)I

    move-result v0

    const-string v1, "callback: "

    const-string v2, "UHFSDK"

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const-string v6, ":"

    const/4 v7, 0x0

    const-string v8, ","

    const/4 v9, 0x0

    const/4 v10, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    if-eqz p1, :cond_17

    .line 1082
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-virtual {p2, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    aget-object p2, p2, v5

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p1, p2}, Lrm/rfidlib/RMLib;->access$2202(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    .line 1078
    :pswitch_1
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$2302(Lrm/rfidlib/RMLib;Z)Z

    goto/16 :goto_1

    .line 1075
    :pswitch_2
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$2502(Lrm/rfidlib/RMLib;Z)Z

    goto/16 :goto_1

    :pswitch_3
    if-eqz p1, :cond_17

    .line 1071
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p1, p2}, Lrm/rfidlib/RMLib;->access$2402(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    .line 1067
    :pswitch_4
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$2302(Lrm/rfidlib/RMLib;Z)Z

    goto/16 :goto_1

    :pswitch_5
    const/4 v0, -0x1

    if-eqz p1, :cond_1

    const-string p1, "\u76d8\u70b9\u6a21\u5f0f:"

    .line 1057
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1058
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-virtual {p2, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    aget-object p2, p2, v10

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p1, p2}, Lrm/rfidlib/RMLib;->access$2202(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    .line 1060
    :cond_0
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v0}, Lrm/rfidlib/RMLib;->access$2202(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    .line 1063
    :cond_1
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v0}, Lrm/rfidlib/RMLib;->access$2202(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    :pswitch_6
    if-eqz p1, :cond_3

    const-string p1, "\u83b7\u53d6\u6e29\u5ea6:"

    .line 1044
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1046
    invoke-virtual {p2, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1047
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    aget-object p1, p1, v10

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$2102(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 1049
    :cond_2
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$2102(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 1052
    :cond_3
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$2102(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 1040
    :pswitch_7
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$2002(Lrm/rfidlib/RMLib;Z)Z

    goto/16 :goto_1

    :pswitch_8
    if-eqz p1, :cond_5

    .line 1025
    invoke-virtual {p2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1026
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    const/4 v0, 0x6

    new-array v0, v0, [I

    invoke-static {p1, v0}, Lrm/rfidlib/RMLib;->access$1902(Lrm/rfidlib/RMLib;[I)[I

    .line 1027
    invoke-virtual {p2, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1028
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1029
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2}, Lrm/rfidlib/RMLib;->access$1900(Lrm/rfidlib/RMLib;)[I

    move-result-object p2

    aget-object v0, p1, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p2, v7

    .line 1030
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2}, Lrm/rfidlib/RMLib;->access$1900(Lrm/rfidlib/RMLib;)[I

    move-result-object p2

    aget-object v0, p1, v10

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p2, v10

    .line 1031
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2}, Lrm/rfidlib/RMLib;->access$1900(Lrm/rfidlib/RMLib;)[I

    move-result-object p2

    aget-object v0, p1, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p2, v5

    .line 1032
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2}, Lrm/rfidlib/RMLib;->access$1900(Lrm/rfidlib/RMLib;)[I

    move-result-object p2

    aget-object v0, p1, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p2, v4

    .line 1033
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2}, Lrm/rfidlib/RMLib;->access$1900(Lrm/rfidlib/RMLib;)[I

    move-result-object p2

    aget-object v0, p1, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p2, v3

    .line 1034
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2}, Lrm/rfidlib/RMLib;->access$1900(Lrm/rfidlib/RMLib;)[I

    move-result-object p2

    const/4 v0, 0x5

    aget-object p1, p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aput p1, p2, v0

    goto/16 :goto_1

    .line 1035
    :cond_4
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$1902(Lrm/rfidlib/RMLib;[I)[I

    goto/16 :goto_1

    .line 1037
    :cond_5
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$1902(Lrm/rfidlib/RMLib;[I)[I

    goto/16 :goto_1

    :pswitch_9
    if-eqz p1, :cond_6

    .line 1020
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p1, p2}, Lrm/rfidlib/RMLib;->access$1802(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    .line 1021
    :cond_6
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v7}, Lrm/rfidlib/RMLib;->access$1802(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    .line 1007
    :pswitch_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_8

    .line 1009
    invoke-virtual {p2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1010
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    new-array v0, v5, [I

    invoke-static {p1, v0}, Lrm/rfidlib/RMLib;->access$1702(Lrm/rfidlib/RMLib;[I)[I

    .line 1011
    invoke-virtual {p2, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1012
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2}, Lrm/rfidlib/RMLib;->access$1700(Lrm/rfidlib/RMLib;)[I

    move-result-object p2

    aget-object v0, p1, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p2, v7

    .line 1013
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2}, Lrm/rfidlib/RMLib;->access$1700(Lrm/rfidlib/RMLib;)[I

    move-result-object p2

    aget-object p1, p1, v10

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aput p1, p2, v10

    goto/16 :goto_1

    .line 1015
    :cond_7
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$1702(Lrm/rfidlib/RMLib;[I)[I

    goto/16 :goto_1

    .line 1016
    :cond_8
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$1702(Lrm/rfidlib/RMLib;[I)[I

    goto/16 :goto_1

    :pswitch_b
    const-string v0, "\u5360\u7a7a\u6bd4"

    .line 1002
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 1003
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$1602(Lrm/rfidlib/RMLib;Z)Z

    goto/16 :goto_1

    :pswitch_c
    if-eqz p1, :cond_9

    .line 998
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v10}, Lrm/rfidlib/RMLib;->access$1502(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    .line 999
    :cond_9
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v7}, Lrm/rfidlib/RMLib;->access$1502(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    :pswitch_d
    if-eqz p1, :cond_b

    .line 987
    invoke-virtual {p2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 988
    invoke-virtual {p2, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 989
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    array-length v0, p1

    new-array v0, v0, [I

    invoke-static {p2, v0}, Lrm/rfidlib/RMLib;->access$1402(Lrm/rfidlib/RMLib;[I)[I

    .line 990
    :goto_0
    array-length p2, p1

    if-ge v7, p2, :cond_17

    .line 991
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2}, Lrm/rfidlib/RMLib;->access$1400(Lrm/rfidlib/RMLib;)[I

    move-result-object p2

    aget-object v0, p1, v7

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    aput v0, p2, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 993
    :cond_a
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$1402(Lrm/rfidlib/RMLib;[I)[I

    goto/16 :goto_1

    .line 994
    :cond_b
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$1402(Lrm/rfidlib/RMLib;[I)[I

    goto/16 :goto_1

    :pswitch_e
    const-string p1, "\u5347\u7ea7\u5931\u8d25"

    .line 977
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 978
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v7}, Lrm/rfidlib/RMLib;->access$1202(Lrm/rfidlib/RMLib;Z)Z

    .line 979
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v10}, Lrm/rfidlib/RMLib;->access$1302(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    :cond_c
    const-string p1, "\u5347\u7ea7\u6210\u529f"

    .line 980
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_17

    .line 981
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v10}, Lrm/rfidlib/RMLib;->access$1202(Lrm/rfidlib/RMLib;Z)Z

    .line 982
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v10}, Lrm/rfidlib/RMLib;->access$1302(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    :pswitch_f
    if-eqz p1, :cond_f

    .line 967
    invoke-virtual {p2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 968
    invoke-virtual {p2, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 969
    aget-object p2, p1, v10

    invoke-virtual {p2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_d

    .line 970
    aget-object p1, p1, v10

    invoke-virtual {p1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 971
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    aget-object p1, p1, v10

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$1102(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 972
    :cond_d
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$1102(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 973
    :cond_e
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$1102(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 974
    :cond_f
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$1102(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    :pswitch_10
    if-eqz p1, :cond_12

    .line 956
    invoke-virtual {p2, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 957
    invoke-virtual {p2, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 958
    aget-object p2, p1, v7

    invoke-virtual {p2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_10

    .line 959
    aget-object p1, p1, v7

    invoke-virtual {p1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 960
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    aget-object p1, p1, v10

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$1002(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 961
    :cond_10
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$1002(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 962
    :cond_11
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$1002(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 963
    :cond_12
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v9}, Lrm/rfidlib/RMLib;->access$1002(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    :pswitch_11
    const-string v0, "\u706d\u6d3b"

    .line 949
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 950
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$902(Lrm/rfidlib/RMLib;Z)Z

    .line 951
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v10}, Lrm/rfidlib/RMLib;->access$702(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    :pswitch_12
    const-string v0, "\u5199\u5165"

    .line 943
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 944
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$802(Lrm/rfidlib/RMLib;Z)Z

    .line 945
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v10}, Lrm/rfidlib/RMLib;->access$702(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    :pswitch_13
    const-string v0, "\u9501\u5b9a\u89e3\u9501"

    .line 937
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 938
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$602(Lrm/rfidlib/RMLib;Z)Z

    .line 939
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v10}, Lrm/rfidlib/RMLib;->access$702(Lrm/rfidlib/RMLib;I)I

    goto/16 :goto_1

    .line 934
    :pswitch_14
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$502(Lrm/rfidlib/RMLib;Z)Z

    goto/16 :goto_1

    :pswitch_15
    const-string v0, "\u5730\u57df\u7d22\u5f15"

    .line 913
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    if-eqz p1, :cond_17

    const-string p1, "CHINA-2"

    .line 915
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 916
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v10}, Lrm/rfidlib/RMLib;->access$402(Lrm/rfidlib/RMLib;I)I

    :cond_13
    const-string p1, "CHINA-1"

    .line 918
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 919
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v7}, Lrm/rfidlib/RMLib;->access$402(Lrm/rfidlib/RMLib;I)I

    :cond_14
    const-string p1, "FCC"

    .line 921
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 922
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v4}, Lrm/rfidlib/RMLib;->access$402(Lrm/rfidlib/RMLib;I)I

    :cond_15
    const-string p1, "ETSI"

    .line 924
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_16

    .line 925
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMLib;->access$402(Lrm/rfidlib/RMLib;I)I

    :cond_16
    const-string p1, "\u81ea\u5b9a\u4e49"

    .line 927
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_17

    .line 928
    iget-object p1, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v3}, Lrm/rfidlib/RMLib;->access$402(Lrm/rfidlib/RMLib;I)I

    goto :goto_1

    :pswitch_16
    const-string v0, "\u8bbe\u7f6e\u5c04\u9891\u5de5\u4f5c\u9891\u7387"

    .line 908
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 909
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$302(Lrm/rfidlib/RMLib;Z)Z

    goto :goto_1

    :pswitch_17
    const-string v0, "\u8bbe\u7f6e\u5929\u7ebf"

    .line 903
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 904
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$202(Lrm/rfidlib/RMLib;Z)Z

    goto :goto_1

    :pswitch_18
    const-string v0, "\u529f\u7387"

    .line 895
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    if-eqz p1, :cond_17

    .line 897
    invoke-virtual {p2, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 898
    iget-object p2, p0, Lrm/rfidlib/RMLib$1;->this$0:Lrm/rfidlib/RMLib;

    aget-object p1, p1, v10

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p2, p1}, Lrm/rfidlib/RMLib;->access$102(Lrm/rfidlib/RMLib;I)I

    :cond_17
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
