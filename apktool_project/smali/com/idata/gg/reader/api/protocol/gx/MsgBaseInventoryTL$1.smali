.class Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryTL$1;
.super Ljava/util/Hashtable;
.source "MsgBaseInventoryTL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryTL;->ackUnpack()V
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
.field final synthetic this$0:Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryTL;


# direct methods
.method constructor <init>(Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryTL;)V
    .locals 1

    .line 114
    iput-object p1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryTL$1;->this$0:Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryTL;

    invoke-direct {p0}, Ljava/util/Hashtable;-><init>()V

    const/4 p1, 0x0

    .line 116
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Success."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryTL$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 117
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Antenna port parameter error."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryTL$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x2

    .line 118
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Filter parameter error."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryTL$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x3

    .line 119
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "TID parameter error."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryTL$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x4

    .line 120
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "User parameter error."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryTL$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x5

    .line 121
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Reserve parameter error."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryTL$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x6

    .line 122
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Other error."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryTL$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
