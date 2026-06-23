.class Lslr/rfidlib/SLRLib$6;
.super Ljava/lang/Object;
.source "SLRLib.java"

# interfaces
.implements Lcom/uhf/api/cls/ReadExceptionListener;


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

    .line 903
    iput-object p1, p0, Lslr/rfidlib/SLRLib$6;->this$0:Lslr/rfidlib/SLRLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public tagReadException(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)V
    .locals 2

    .line 906
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq p2, v0, :cond_0

    .line 907
    new-instance p2, Lcom/uhf/api/cls/ErrInfo;

    invoke-direct {p2}, Lcom/uhf/api/cls/ErrInfo;-><init>()V

    .line 908
    invoke-virtual {p1, p2}, Lcom/uhf/api/cls/Reader;->GetLastDetailError(Lcom/uhf/api/cls/ErrInfo;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 910
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "last errcode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p2, Lcom/uhf/api/cls/ErrInfo;->derrcode:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  errstr:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p2, Lcom/uhf/api/cls/ErrInfo;->errstr:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
