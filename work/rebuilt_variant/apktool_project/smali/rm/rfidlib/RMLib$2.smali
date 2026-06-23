.class Lrm/rfidlib/RMLib$2;
.super Ljava/lang/Object;
.source "RMLib.java"

# interfaces
.implements Landroid/rmapi/listener/Read_Callbacklistener;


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

    .line 1090
    iput-object p1, p0, Lrm/rfidlib/RMLib$2;->this$0:Lrm/rfidlib/RMLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read_Callback(Ljava/lang/Boolean;Ljava/lang/String;)V
    .locals 1

    .line 1093
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 1094
    iget-object p1, p0, Lrm/rfidlib/RMLib$2;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, p2}, Lrm/rfidlib/RMLib;->access$2602(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;

    .line 1095
    iget-object p1, p0, Lrm/rfidlib/RMLib$2;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v0}, Lrm/rfidlib/RMLib;->access$702(Lrm/rfidlib/RMLib;I)I

    goto :goto_0

    .line 1097
    :cond_0
    iget-object p1, p0, Lrm/rfidlib/RMLib$2;->this$0:Lrm/rfidlib/RMLib;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lrm/rfidlib/RMLib;->access$2602(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;

    .line 1098
    iget-object p1, p0, Lrm/rfidlib/RMLib$2;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v0}, Lrm/rfidlib/RMLib;->access$702(Lrm/rfidlib/RMLib;I)I

    :goto_0
    return-void
.end method
