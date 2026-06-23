.class public Lcom/idata/gg/reader/api/protocol/gx/ParamGJbSimEditPwd;
.super Lcom/idata/gg/reader/api/protocol/gx/Parameter;
.source "ParamGJbSimEditPwd.java"


# instance fields
.field private newManagerPwd:Ljava/lang/String;

.field private oldManagerPwd:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/idata/gg/reader/api/protocol/gx/Parameter;-><init>()V

    return-void
.end method


# virtual methods
.method public getNewManagerPwd()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/ParamGJbSimEditPwd;->newManagerPwd:Ljava/lang/String;

    return-object v0
.end method

.method public getOldManagerPwd()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/ParamGJbSimEditPwd;->oldManagerPwd:Ljava/lang/String;

    return-object v0
.end method

.method public setNewManagerPwd(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/idata/gg/reader/api/protocol/gx/ParamGJbSimEditPwd;->newManagerPwd:Ljava/lang/String;

    return-void
.end method

.method public setOldManagerPwd(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/idata/gg/reader/api/protocol/gx/ParamGJbSimEditPwd;->oldManagerPwd:Ljava/lang/String;

    return-void
.end method

.method public toBytes()[B
    .locals 2

    .line 34
    invoke-static {}, Lcom/idata/gg/reader/api/utils/BitBuffer;->allocateDynamic()Lcom/idata/gg/reader/api/utils/BitBuffer;

    move-result-object v0

    .line 35
    iget-object v1, p0, Lcom/idata/gg/reader/api/protocol/gx/ParamGJbSimEditPwd;->oldManagerPwd:Ljava/lang/String;

    invoke-static {v1}, Lcom/idata/gg/reader/api/utils/HexUtils;->hexString2Bytes(Ljava/lang/String;)[B

    move-result-object v1

    .line 36
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/utils/BitBuffer;->put([B)Lcom/idata/gg/reader/api/utils/BitBuffer;

    .line 37
    iget-object v1, p0, Lcom/idata/gg/reader/api/protocol/gx/ParamGJbSimEditPwd;->newManagerPwd:Ljava/lang/String;

    invoke-static {v1}, Lcom/idata/gg/reader/api/utils/HexUtils;->hexString2Bytes(Ljava/lang/String;)[B

    move-result-object v1

    .line 38
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/utils/BitBuffer;->put([B)Lcom/idata/gg/reader/api/utils/BitBuffer;

    .line 39
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/utils/BitBuffer;->asByteArray()[B

    move-result-object v0

    return-object v0
.end method
