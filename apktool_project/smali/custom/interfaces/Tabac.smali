.class public Lcustom/interfaces/Tabac;
.super Ljava/lang/Object;
.source "Tabac.java"


# instance fields
.field public uhfManager:Lcom/uhf/base/UHFManager;


# direct methods
.method public constructor <init>(Lcom/uhf/base/UHFModuleType;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    invoke-static {p1}, Lcom/uhf/base/UHFManager;->getUHFImplSigleInstance(Lcom/uhf/base/UHFModuleType;)Lcom/uhf/base/UHFManager;

    move-result-object p1

    iput-object p1, p0, Lcustom/interfaces/Tabac;->uhfManager:Lcom/uhf/base/UHFManager;

    return-void
.end method


# virtual methods
.method public connectCom(Ljava/lang/String;I)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public disconnectCom()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getPower(Ljava/util/Map;)I
    .locals 2

    .line 85
    iget-object v0, p0, Lcustom/interfaces/Tabac;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->powerGet()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 89
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "powder"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    return p1
.end method

.method public getPowerRange(Ljava/util/Map;)I
    .locals 8

    .line 94
    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v0

    sget-object v1, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    const/16 v2, 0x21

    .line 104
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x5

    .line 103
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    const-string v6, "max"

    const-string v7, "min"

    if-ne v0, v1, :cond_2

    .line 95
    iget-object v0, p0, Lcustom/interfaces/Tabac;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->getUHFModuleType()Ljava/lang/String;

    move-result-object v0

    .line 96
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v3

    :cond_0
    const-string v1, "5100"

    .line 99
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 100
    invoke-interface {p1, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x1e

    .line 101
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 103
    :cond_1
    invoke-interface {p1, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    invoke-interface {p1, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 107
    :cond_2
    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v0

    sget-object v1, Lcom/uhf/base/UHFModuleType;->UM_MODULE:Lcom/uhf/base/UHFModuleType;

    if-ne v0, v1, :cond_6

    .line 108
    iget-object v0, p0, Lcustom/interfaces/Tabac;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->hardwareVerGet()Ljava/lang/String;

    move-result-object v0

    .line 109
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 112
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x37

    if-eq v0, v1, :cond_4

    const/16 v1, 0x34

    if-eq v0, v1, :cond_4

    const/16 v1, 0x35

    if-ne v0, v1, :cond_3

    goto :goto_0

    .line 117
    :cond_3
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x19

    .line 118
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 114
    :cond_4
    :goto_0
    invoke-interface {p1, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    invoke-interface {p1, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_5
    return v3

    :cond_6
    :goto_1
    return v5
.end method

.method public powerOff()I
    .locals 1

    .line 27
    iget-object v0, p0, Lcustom/interfaces/Tabac;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->powerOff()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public powerOn()I
    .locals 1

    .line 22
    iget-object v0, p0, Lcustom/interfaces/Tabac;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->powerOn()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public readTagTids(Ljava/util/List;)I
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lcustom/interfaces/Tabac;->uhfManager:Lcom/uhf/base/UHFManager;

    const-string v1, "00000000"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, ""

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x6

    invoke-virtual/range {v0 .. v8}, Lcom/uhf/base/UHFManager;->readTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 44
    :cond_0
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    return p1
.end method

.method public readTags(IIILjava/lang/String;Ljava/util/List;)I
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)I"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 49
    rem-int/lit8 v1, p3, 0x2

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 51
    :cond_0
    iget-object v3, v0, Lcustom/interfaces/Tabac;->uhfManager:Lcom/uhf/base/UHFManager;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    div-int/lit8 v11, p3, 0x2

    const-string v8, ""

    move-object/from16 v4, p4

    move/from16 v9, p1

    move/from16 v10, p2

    invoke-virtual/range {v3 .. v11}, Lcom/uhf/base/UHFManager;->readTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;

    move-result-object v1

    .line 52
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 53
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    return v2

    :cond_1
    const/4 v4, 0x2

    move/from16 v5, p1

    if-ne v5, v4, :cond_2

    move-object v4, v1

    goto :goto_0

    .line 61
    :cond_2
    iget-object v12, v0, Lcustom/interfaces/Tabac;->uhfManager:Lcom/uhf/base/UHFManager;

    mul-int/lit8 v15, p2, 0x10

    mul-int/lit8 v16, p3, 0x8

    const/16 v18, 0x2

    const/16 v19, 0x0

    const/16 v20, 0x6

    move-object/from16 v13, p4

    move/from16 v14, p1

    move-object/from16 v17, v1

    invoke-virtual/range {v12 .. v20}, Lcom/uhf/base/UHFManager;->readTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;

    move-result-object v4

    .line 62
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    return v2

    :cond_3
    :goto_0
    const-string v2, "tid"

    .line 66
    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "data"

    .line 67
    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v1, p5

    .line 68
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    return v1
.end method

.method public setPower(I)I
    .locals 1

    .line 80
    iget-object v0, p0, Lcustom/interfaces/Tabac;->uhfManager:Lcom/uhf/base/UHFManager;

    invoke-virtual {v0, p1}, Lcom/uhf/base/UHFManager;->powerSet(I)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public writeTag(IIILjava/lang/String;Ljava/lang/String;)I
    .locals 12

    .line 73
    rem-int/lit8 v0, p3, 0x2

    const/4 v10, 0x1

    if-eqz v0, :cond_0

    return v10

    :cond_0
    move-object v11, p0

    .line 75
    iget-object v0, v11, Lcustom/interfaces/Tabac;->uhfManager:Lcom/uhf/base/UHFManager;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, ""

    move-object/from16 v1, p4

    move v6, p1

    move v7, p2

    move v8, p3

    move-object/from16 v9, p5

    invoke-virtual/range {v0 .. v9}, Lcom/uhf/base/UHFManager;->writeTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z

    move-result v0

    xor-int/2addr v0, v10

    return v0
.end method
