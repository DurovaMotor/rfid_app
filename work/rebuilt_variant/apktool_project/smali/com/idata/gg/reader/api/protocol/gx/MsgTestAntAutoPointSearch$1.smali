.class Lcom/idata/gg/reader/api/protocol/gx/MsgTestAntAutoPointSearch$1;
.super Ljava/util/HashMap;
.source "MsgTestAntAutoPointSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/gg/reader/api/protocol/gx/MsgTestAntAutoPointSearch;->ackUnpack()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/HashMap<",
        "Ljava/lang/Byte;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/idata/gg/reader/api/protocol/gx/MsgTestAntAutoPointSearch;


# direct methods
.method constructor <init>(Lcom/idata/gg/reader/api/protocol/gx/MsgTestAntAutoPointSearch;)V
    .locals 1

    .line 47
    iput-object p1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgTestAntAutoPointSearch$1;->this$0:Lcom/idata/gg/reader/api/protocol/gx/MsgTestAntAutoPointSearch;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 p1, 0x0

    .line 49
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Success."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgTestAntAutoPointSearch$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 50
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "failure."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgTestAntAutoPointSearch$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
