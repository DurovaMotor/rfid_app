.class Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange$1;
.super Ljava/util/Hashtable;
.source "MsgBaseSetFreqRange.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->ackUnpack()V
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
.field final synthetic this$0:Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;


# direct methods
.method constructor <init>(Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;)V
    .locals 1

    .line 73
    iput-object p1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange$1;->this$0:Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;

    invoke-direct {p0}, Ljava/util/Hashtable;-><init>()V

    const/4 p1, 0x0

    .line 75
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Success."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 76
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Frequency parameter not supported."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x2

    .line 77
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Save failure."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
