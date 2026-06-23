.class synthetic Lslr/rfidlib/SLRLib$8;
.super Ljava/lang/Object;
.source "SLRLib.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lslr/rfidlib/SLRLib;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$uhf$api$cls$Reader$Region_Conf:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 544
    invoke-static {}, Lcom/uhf/api/cls/Reader$Region_Conf;->values()[Lcom/uhf/api/cls/Reader$Region_Conf;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lslr/rfidlib/SLRLib$8;->$SwitchMap$com$uhf$api$cls$Reader$Region_Conf:[I

    :try_start_0
    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PRC:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {v1}, Lcom/uhf/api/cls/Reader$Region_Conf;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lslr/rfidlib/SLRLib$8;->$SwitchMap$com$uhf$api$cls$Reader$Region_Conf:[I

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_EU3:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {v1}, Lcom/uhf/api/cls/Reader$Region_Conf;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lslr/rfidlib/SLRLib$8;->$SwitchMap$com$uhf$api$cls$Reader$Region_Conf:[I

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NA:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {v1}, Lcom/uhf/api/cls/Reader$Region_Conf;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lslr/rfidlib/SLRLib$8;->$SwitchMap$com$uhf$api$cls$Reader$Region_Conf:[I

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PRC2:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {v1}, Lcom/uhf/api/cls/Reader$Region_Conf;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method
