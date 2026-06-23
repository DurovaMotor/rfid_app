.class Lcom/idata/gg/reader/api/protocol/gx/MsgAppCykeoAccessControl$1;
.super Ljava/util/Hashtable;
.source "MsgAppCykeoAccessControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/gg/reader/api/protocol/gx/MsgAppCykeoAccessControl;->ackUnpack()V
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
.field final synthetic this$0:Lcom/idata/gg/reader/api/protocol/gx/MsgAppCykeoAccessControl;


# direct methods
.method constructor <init>(Lcom/idata/gg/reader/api/protocol/gx/MsgAppCykeoAccessControl;)V
    .locals 1

    .line 85
    iput-object p1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgAppCykeoAccessControl$1;->this$0:Lcom/idata/gg/reader/api/protocol/gx/MsgAppCykeoAccessControl;

    invoke-direct {p0}, Ljava/util/Hashtable;-><init>()V

    const/4 p1, 0x0

    .line 87
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Success."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgAppCykeoAccessControl$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 88
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const-string v0, "Failed."

    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgAppCykeoAccessControl$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
