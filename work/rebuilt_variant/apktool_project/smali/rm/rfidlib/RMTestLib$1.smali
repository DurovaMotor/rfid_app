.class Lrm/rfidlib/RMTestLib$1;
.super Ljava/lang/Object;
.source "RMTestLib.java"

# interfaces
.implements Landroid/rmapi/listener/CallbackListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrm/rfidlib/RMTestLib;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lrm/rfidlib/RMTestLib;


# direct methods
.method constructor <init>(Lrm/rfidlib/RMTestLib;)V
    .locals 0

    .line 1059
    iput-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public callback(ZLjava/lang/String;)V
    .locals 7

    .line 1062
    iget-object v0, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {v0}, Lrm/rfidlib/RMTestLib;->access$000(Lrm/rfidlib/RMTestLib;)I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    if-eqz p1, :cond_17

    .line 1250
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    const-string v0, ","

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    aget-object p2, p2, v3

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p1, p2}, Lrm/rfidlib/RMTestLib;->access$2102(Lrm/rfidlib/RMTestLib;I)I

    goto/16 :goto_1

    .line 1246
    :pswitch_1
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$2202(Lrm/rfidlib/RMTestLib;Z)Z

    goto/16 :goto_1

    .line 1243
    :pswitch_2
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$2402(Lrm/rfidlib/RMTestLib;Z)Z

    goto/16 :goto_1

    :pswitch_3
    if-eqz p1, :cond_17

    .line 1239
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p1, p2}, Lrm/rfidlib/RMTestLib;->access$2302(Lrm/rfidlib/RMTestLib;I)I

    goto/16 :goto_1

    .line 1235
    :pswitch_4
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$2202(Lrm/rfidlib/RMTestLib;Z)Z

    goto/16 :goto_1

    :pswitch_5
    const/4 v0, -0x1

    if-eqz p1, :cond_1

    const-string p1, "\u76d8\u70b9\u6a21\u5f0f:"

    .line 1225
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1226
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    const-string v0, ":"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    aget-object p2, p2, v6

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p1, p2}, Lrm/rfidlib/RMTestLib;->access$2102(Lrm/rfidlib/RMTestLib;I)I

    goto/16 :goto_1

    .line 1228
    :cond_0
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v0}, Lrm/rfidlib/RMTestLib;->access$2102(Lrm/rfidlib/RMTestLib;I)I

    goto/16 :goto_1

    .line 1231
    :cond_1
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v0}, Lrm/rfidlib/RMTestLib;->access$2102(Lrm/rfidlib/RMTestLib;I)I

    goto/16 :goto_1

    :pswitch_6
    if-eqz p1, :cond_3

    const-string p1, "\u83b7\u53d6\u6e29\u5ea6:"

    .line 1212
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, ":"

    .line 1214
    invoke-virtual {p2, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1215
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    aget-object p1, p1, v6

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$2002(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 1217
    :cond_2
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$2002(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 1220
    :cond_3
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$2002(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 1208
    :pswitch_7
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$1902(Lrm/rfidlib/RMTestLib;Z)Z

    goto/16 :goto_1

    :pswitch_8
    if-eqz p1, :cond_5

    const-string p1, ","

    .line 1193
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1194
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    const/4 v0, 0x6

    new-array v0, v0, [I

    invoke-static {p1, v0}, Lrm/rfidlib/RMTestLib;->access$1802(Lrm/rfidlib/RMTestLib;[I)[I

    const-string p1, ","

    .line 1195
    invoke-virtual {p2, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1196
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "callback: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "UHFSDK"

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1197
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2}, Lrm/rfidlib/RMTestLib;->access$1800(Lrm/rfidlib/RMTestLib;)[I

    move-result-object p2

    aget-object v0, p1, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p2, v4

    .line 1198
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2}, Lrm/rfidlib/RMTestLib;->access$1800(Lrm/rfidlib/RMTestLib;)[I

    move-result-object p2

    aget-object v0, p1, v6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p2, v6

    .line 1199
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2}, Lrm/rfidlib/RMTestLib;->access$1800(Lrm/rfidlib/RMTestLib;)[I

    move-result-object p2

    aget-object v0, p1, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p2, v3

    .line 1200
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2}, Lrm/rfidlib/RMTestLib;->access$1800(Lrm/rfidlib/RMTestLib;)[I

    move-result-object p2

    aget-object v0, p1, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p2, v2

    .line 1201
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2}, Lrm/rfidlib/RMTestLib;->access$1800(Lrm/rfidlib/RMTestLib;)[I

    move-result-object p2

    aget-object v0, p1, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p2, v1

    .line 1202
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2}, Lrm/rfidlib/RMTestLib;->access$1800(Lrm/rfidlib/RMTestLib;)[I

    move-result-object p2

    const/4 v0, 0x5

    aget-object p1, p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aput p1, p2, v0

    goto/16 :goto_1

    .line 1203
    :cond_4
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$1802(Lrm/rfidlib/RMTestLib;[I)[I

    goto/16 :goto_1

    .line 1205
    :cond_5
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$1802(Lrm/rfidlib/RMTestLib;[I)[I

    goto/16 :goto_1

    :pswitch_9
    if-eqz p1, :cond_6

    .line 1188
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p1, p2}, Lrm/rfidlib/RMTestLib;->access$1702(Lrm/rfidlib/RMTestLib;I)I

    goto/16 :goto_1

    .line 1189
    :cond_6
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v4}, Lrm/rfidlib/RMTestLib;->access$1702(Lrm/rfidlib/RMTestLib;I)I

    goto/16 :goto_1

    .line 1175
    :pswitch_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "callback: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UHFSDK"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_8

    const-string p1, ","

    .line 1177
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1178
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    new-array v0, v3, [I

    invoke-static {p1, v0}, Lrm/rfidlib/RMTestLib;->access$1602(Lrm/rfidlib/RMTestLib;[I)[I

    const-string p1, ","

    .line 1179
    invoke-virtual {p2, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1180
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2}, Lrm/rfidlib/RMTestLib;->access$1600(Lrm/rfidlib/RMTestLib;)[I

    move-result-object p2

    aget-object v0, p1, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, p2, v4

    .line 1181
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2}, Lrm/rfidlib/RMTestLib;->access$1600(Lrm/rfidlib/RMTestLib;)[I

    move-result-object p2

    aget-object p1, p1, v6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aput p1, p2, v6

    goto/16 :goto_1

    .line 1183
    :cond_7
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$1602(Lrm/rfidlib/RMTestLib;[I)[I

    goto/16 :goto_1

    .line 1184
    :cond_8
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$1602(Lrm/rfidlib/RMTestLib;[I)[I

    goto/16 :goto_1

    :pswitch_b
    const-string v0, "\u5360\u7a7a\u6bd4"

    .line 1170
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 1171
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$1502(Lrm/rfidlib/RMTestLib;Z)Z

    goto/16 :goto_1

    :pswitch_c
    if-eqz p1, :cond_9

    .line 1166
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v6}, Lrm/rfidlib/RMTestLib;->access$1402(Lrm/rfidlib/RMTestLib;I)I

    goto/16 :goto_1

    .line 1167
    :cond_9
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v4}, Lrm/rfidlib/RMTestLib;->access$1402(Lrm/rfidlib/RMTestLib;I)I

    goto/16 :goto_1

    :pswitch_d
    if-eqz p1, :cond_b

    const-string p1, ","

    .line 1155
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_a

    const-string p1, ","

    .line 1156
    invoke-virtual {p2, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1157
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    array-length v0, p1

    new-array v0, v0, [I

    invoke-static {p2, v0}, Lrm/rfidlib/RMTestLib;->access$1302(Lrm/rfidlib/RMTestLib;[I)[I

    .line 1158
    :goto_0
    array-length p2, p1

    if-ge v4, p2, :cond_17

    .line 1159
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2}, Lrm/rfidlib/RMTestLib;->access$1300(Lrm/rfidlib/RMTestLib;)[I

    move-result-object p2

    aget-object v0, p1, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    aput v0, p2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1161
    :cond_a
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$1302(Lrm/rfidlib/RMTestLib;[I)[I

    goto/16 :goto_1

    .line 1162
    :cond_b
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$1302(Lrm/rfidlib/RMTestLib;[I)[I

    goto/16 :goto_1

    :pswitch_e
    const-string p1, "\u5347\u7ea7\u5931\u8d25"

    .line 1147
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 1148
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v4}, Lrm/rfidlib/RMTestLib;->access$1202(Lrm/rfidlib/RMTestLib;Z)Z

    goto/16 :goto_1

    :cond_c
    const-string p1, "\u5347\u7ea7\u6210\u529f"

    .line 1149
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_17

    .line 1150
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v6}, Lrm/rfidlib/RMTestLib;->access$1202(Lrm/rfidlib/RMTestLib;Z)Z

    goto/16 :goto_1

    :pswitch_f
    if-eqz p1, :cond_f

    const-string p1, ","

    .line 1137
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_e

    const-string p1, ","

    .line 1138
    invoke-virtual {p2, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1139
    aget-object p2, p1, v6

    const-string v0, ":"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_d

    .line 1140
    aget-object p1, p1, v6

    const-string p2, ":"

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1141
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    aget-object p1, p1, v6

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$1102(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 1142
    :cond_d
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$1102(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 1143
    :cond_e
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$1102(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 1144
    :cond_f
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$1102(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    :pswitch_10
    if-eqz p1, :cond_12

    const-string p1, ","

    .line 1126
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_11

    const-string p1, ","

    .line 1127
    invoke-virtual {p2, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1128
    aget-object p2, p1, v4

    const-string v0, ":"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_10

    .line 1129
    aget-object p1, p1, v4

    const-string p2, ":"

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1130
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    aget-object p1, p1, v6

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$1002(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 1131
    :cond_10
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$1002(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 1132
    :cond_11
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$1002(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    .line 1133
    :cond_12
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v5}, Lrm/rfidlib/RMTestLib;->access$1002(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_1

    :pswitch_11
    const-string v0, "\u706d\u6d3b"

    .line 1119
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 1120
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$902(Lrm/rfidlib/RMTestLib;Z)Z

    .line 1121
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v6}, Lrm/rfidlib/RMTestLib;->access$702(Lrm/rfidlib/RMTestLib;I)I

    goto/16 :goto_1

    :pswitch_12
    const-string v0, "\u5199\u5165"

    .line 1113
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 1114
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$802(Lrm/rfidlib/RMTestLib;Z)Z

    .line 1115
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v6}, Lrm/rfidlib/RMTestLib;->access$702(Lrm/rfidlib/RMTestLib;I)I

    goto/16 :goto_1

    :pswitch_13
    const-string v0, "\u9501\u5b9a\u89e3\u9501"

    .line 1107
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 1108
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$602(Lrm/rfidlib/RMTestLib;Z)Z

    .line 1109
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v6}, Lrm/rfidlib/RMTestLib;->access$702(Lrm/rfidlib/RMTestLib;I)I

    goto/16 :goto_1

    .line 1104
    :pswitch_14
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$502(Lrm/rfidlib/RMTestLib;Z)Z

    goto/16 :goto_1

    :pswitch_15
    const-string v0, "\u5730\u57df\u7d22\u5f15"

    .line 1083
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    if-eqz p1, :cond_17

    const-string p1, "CHINA-2"

    .line 1085
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 1086
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v6}, Lrm/rfidlib/RMTestLib;->access$402(Lrm/rfidlib/RMTestLib;I)I

    :cond_13
    const-string p1, "CHINA-1"

    .line 1088
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 1089
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v4}, Lrm/rfidlib/RMTestLib;->access$402(Lrm/rfidlib/RMTestLib;I)I

    :cond_14
    const-string p1, "FCC"

    .line 1091
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 1092
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v2}, Lrm/rfidlib/RMTestLib;->access$402(Lrm/rfidlib/RMTestLib;I)I

    :cond_15
    const-string p1, "ETSI"

    .line 1094
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_16

    .line 1095
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v3}, Lrm/rfidlib/RMTestLib;->access$402(Lrm/rfidlib/RMTestLib;I)I

    :cond_16
    const-string p1, "\u81ea\u5b9a\u4e49"

    .line 1097
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_17

    .line 1098
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v1}, Lrm/rfidlib/RMTestLib;->access$402(Lrm/rfidlib/RMTestLib;I)I

    goto :goto_1

    :pswitch_16
    const-string v0, "\u8bbe\u7f6e\u5c04\u9891\u5de5\u4f5c\u9891\u7387"

    .line 1078
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 1079
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$302(Lrm/rfidlib/RMTestLib;Z)Z

    goto :goto_1

    :pswitch_17
    const-string v0, "\u8bbe\u7f6e\u5929\u7ebf"

    .line 1073
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    .line 1074
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$202(Lrm/rfidlib/RMTestLib;Z)Z

    goto :goto_1

    :pswitch_18
    const-string v0, "\u529f\u7387"

    .line 1064
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    if-eqz p1, :cond_17

    const-string p1, ":"

    .line 1066
    invoke-virtual {p2, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1067
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    aget-object p1, p1, v6

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p2, p1}, Lrm/rfidlib/RMTestLib;->access$102(Lrm/rfidlib/RMTestLib;I)I

    .line 1255
    :cond_17
    :goto_1
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    iget-object p1, p1, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 1256
    :try_start_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$1;->this$0:Lrm/rfidlib/RMTestLib;

    iget-object p2, p2, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/Object;->notify()V

    .line 1257
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2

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
