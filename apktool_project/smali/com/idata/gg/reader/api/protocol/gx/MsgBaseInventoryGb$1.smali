.class Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb$1;
.super Ljava/util/Hashtable;
.source "MsgBaseInventoryGb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;->ackUnpack()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/Hashtable<",
        "Ljava/lang/Byte;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;


# direct methods
.method constructor <init>(Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;)V
    .locals 1

    .line 189
    iput-object p1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb$1;->this$0:Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;

    invoke-direct {p0}, Ljava/util/Hashtable;-><init>()V

    const/4 p1, 0x0

    .line 192
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Success."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 193
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Antenna port parameter error."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x2

    .line 194
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Filter parameter error."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x3

    .line 195
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Tid parameter error."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x4

    .line 196
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Userdata parameter error."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x5

    .line 197
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Other error."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
