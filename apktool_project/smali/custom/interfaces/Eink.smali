.class public Lcustom/interfaces/Eink;
.super Ljava/lang/Object;
.source "Eink.java"


# instance fields
.field public uhfManager:Lcom/uhf/base/UHFManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    sget-object v0, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {v0}, Lcom/uhf/base/UHFManager;->getUHFImplSigleInstance(Lcom/uhf/base/UHFModuleType;)Lcom/uhf/base/UHFManager;

    move-result-object v0

    iput-object v0, p0, Lcustom/interfaces/Eink;->uhfManager:Lcom/uhf/base/UHFManager;

    return-void
.end method


# virtual methods
.method public powerGet()I
    .locals 1

    .line 31
    iget-object v0, p0, Lcustom/interfaces/Eink;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->powerGet()I

    move-result v0

    return v0
.end method

.method public powerOff()Z
    .locals 1

    .line 23
    iget-object v0, p0, Lcustom/interfaces/Eink;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->powerOff()Z

    move-result v0

    return v0
.end method

.method public powerOn()Z
    .locals 1

    .line 19
    iget-object v0, p0, Lcustom/interfaces/Eink;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->powerOn()Z

    move-result v0

    return v0
.end method

.method public powerSet(I)Z
    .locals 1

    .line 27
    iget-object v0, p0, Lcustom/interfaces/Eink;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0, p1}, Lcom/uhf/base/UHFManager;->powerSet(I)Z

    move-result p1

    return p1
.end method

.method public readTag(II)Ljava/lang/String;
    .locals 10

    const/high16 v0, 0x25000000

    add-int v8, p1, v0

    .line 62
    iget-object v1, p0, Lcustom/interfaces/Eink;->uhfManager:Lcom/uhf/base/UHFManager;

    const-string v2, "00000000"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v6, "00000000"

    const/4 v7, 0x3

    move v9, p2

    invoke-virtual/range {v1 .. v9}, Lcom/uhf/base/UHFManager;->readTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public readTagFromBuffer()[Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Lcustom/interfaces/Eink;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->readTagFromBuffer()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setWriteMode(I)Z
    .locals 1

    .line 35
    iget-object v0, p0, Lcustom/interfaces/Eink;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0, p1}, Lcom/uhf/base/UHFManager;->setWriteMode(I)Z

    move-result p1

    return p1
.end method

.method public startInventoryTag()V
    .locals 2

    .line 66
    iget-object v0, p0, Lcustom/interfaces/Eink;->uhfManager:Lcom/uhf/base/UHFManager;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->slrInventoryModeSet(I)Z

    .line 67
    iget-object v0, p0, Lcustom/interfaces/Eink;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->startInventoryTag()Z

    return-void
.end method

.method public stopInventory()Z
    .locals 1

    .line 75
    iget-object v0, p0, Lcustom/interfaces/Eink;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->stopInventory()Z

    move-result v0

    return v0
.end method

.method public writeTag(ILjava/lang/String;)Z
    .locals 16

    move-object/from16 v0, p0

    .line 40
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v1

    div-int/lit8 v1, v1, 0x4

    const/high16 v2, 0x25000000

    add-int v12, p1, v2

    .line 42
    iget-object v2, v0, Lcustom/interfaces/Eink;->uhfManager:Lcom/uhf/base/UHFManager;

    const-string v3, "00000000"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "00000000"

    const/4 v8, 0x3

    move v9, v12

    move v10, v1

    move-object/from16 v11, p2

    invoke-virtual/range {v2 .. v11}, Lcom/uhf/base/UHFManager;->writeTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z

    move-result v2

    .line 43
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "writeTag: "

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v14, "TAG"

    invoke-static {v14, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v2, :cond_2

    const/4 v11, 0x0

    :goto_0
    const/16 v3, 0xa

    if-ge v11, v3, :cond_2

    const-wide/16 v3, 0xc8

    .line 46
    invoke-static {v3, v4}, Landroid/os/SystemClock;->sleep(J)V

    if-eqz v2, :cond_0

    goto :goto_1

    .line 50
    :cond_0
    iget-object v2, v0, Lcustom/interfaces/Eink;->uhfManager:Lcom/uhf/base/UHFManager;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x3

    const-string v3, "00000000"

    const-string v7, "00000000"

    move v9, v12

    move v10, v1

    move v15, v11

    move-object/from16 v11, p2

    invoke-virtual/range {v2 .. v11}, Lcom/uhf/base/UHFManager;->writeTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z

    move-result v2

    .line 51
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v3, 0x9

    if-lt v15, v3, :cond_1

    if-nez v2, :cond_1

    const/4 v3, 0x0

    return v3

    :cond_1
    const/4 v3, 0x0

    add-int/lit8 v11, v15, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v2
.end method
