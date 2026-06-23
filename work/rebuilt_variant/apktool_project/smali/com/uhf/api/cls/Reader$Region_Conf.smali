.class public final enum Lcom/uhf/api/cls/Reader$Region_Conf;
.super Ljava/lang/Enum;
.source "Reader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/api/cls/Reader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Region_Conf"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/uhf/api/cls/Reader$Region_Conf;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_AUSTRALIA:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_BRAZIL:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_CE_HIGH:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_CE_LOW_HIGH:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_EU:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_EU2:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_EU3:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_HK:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_IN:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_INDONESIA:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_ISRAEL:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_JP:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_KR:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_MALAYSIA:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_NA:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_NEW_ZEALAND:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_NONE:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_OPEN:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_PERU:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_PHILIPPINES:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_PRC:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_PRC2:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_RUSSIA:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_SINGAPORE:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_SOUTH_AFRICA:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_TAIWAN:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_THAILAND:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_URUGUAY:Lcom/uhf/api/cls/Reader$Region_Conf;

.field public static final enum RG_VIETNAM:Lcom/uhf/api/cls/Reader$Region_Conf;


# instance fields
.field p_v:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 199
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/4 v1, 0x0

    const-string v2, "RG_NONE"

    invoke-direct {v0, v2, v1, v1}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NONE:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 200
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/4 v2, 0x1

    const-string v3, "RG_NA"

    invoke-direct {v0, v3, v2, v2}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NA:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 201
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/4 v3, 0x2

    const-string v4, "RG_EU"

    invoke-direct {v0, v4, v3, v3}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_EU:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 202
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/4 v4, 0x7

    const/4 v5, 0x3

    const-string v6, "RG_EU2"

    invoke-direct {v0, v6, v5, v4}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_EU2:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 203
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v6, 0x8

    const/4 v7, 0x4

    const-string v8, "RG_EU3"

    invoke-direct {v0, v8, v7, v6}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_EU3:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 204
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/4 v8, 0x5

    const-string v9, "RG_KR"

    invoke-direct {v0, v9, v8, v5}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_KR:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 205
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/4 v9, 0x6

    const-string v10, "RG_PRC"

    invoke-direct {v0, v10, v9, v9}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PRC:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 206
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v10, 0xa

    const-string v11, "RG_PRC2"

    invoke-direct {v0, v11, v4, v10}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PRC2:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 207
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const-string v11, "RG_OPEN"

    const/16 v12, 0xff

    invoke-direct {v0, v11, v6, v12}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_OPEN:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 208
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const-string v11, "RG_IN"

    const/16 v12, 0x9

    invoke-direct {v0, v11, v12, v7}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_IN:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 209
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const-string v11, "RG_JP"

    invoke-direct {v0, v11, v10, v8}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_JP:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 210
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v11, 0xc

    const-string v12, "RG_CE_HIGH"

    const/16 v13, 0xb

    invoke-direct {v0, v12, v13, v11}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_CE_HIGH:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 211
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v12, 0xd

    const-string v13, "RG_HK"

    invoke-direct {v0, v13, v11, v12}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_HK:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 212
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v13, 0xe

    const-string v14, "RG_TAIWAN"

    invoke-direct {v0, v14, v12, v13}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_TAIWAN:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 213
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v14, 0xf

    const-string v15, "RG_MALAYSIA"

    invoke-direct {v0, v15, v13, v14}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_MALAYSIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 214
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v15, 0x10

    const-string v13, "RG_SOUTH_AFRICA"

    invoke-direct {v0, v13, v14, v15}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_SOUTH_AFRICA:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 215
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v13, 0x11

    const-string v14, "RG_BRAZIL"

    invoke-direct {v0, v14, v15, v13}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_BRAZIL:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 216
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v14, 0x12

    const-string v15, "RG_THAILAND"

    invoke-direct {v0, v15, v13, v14}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_THAILAND:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 217
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v15, 0x13

    const-string v13, "RG_SINGAPORE"

    invoke-direct {v0, v13, v14, v15}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_SINGAPORE:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 218
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v13, 0x14

    const-string v14, "RG_AUSTRALIA"

    invoke-direct {v0, v14, v15, v13}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_AUSTRALIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 219
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v14, 0x16

    const-string v15, "RG_URUGUAY"

    invoke-direct {v0, v15, v13, v14}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_URUGUAY:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 220
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v15, 0x17

    const-string v13, "RG_VIETNAM"

    const/16 v12, 0x15

    invoke-direct {v0, v13, v12, v15}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_VIETNAM:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 221
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v12, 0x18

    const-string v13, "RG_ISRAEL"

    invoke-direct {v0, v13, v14, v12}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_ISRAEL:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 222
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const-string v13, "RG_PHILIPPINES"

    const/16 v14, 0x19

    invoke-direct {v0, v13, v15, v14}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PHILIPPINES:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 223
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const-string v13, "RG_INDONESIA"

    const/16 v14, 0x1a

    invoke-direct {v0, v13, v12, v14}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_INDONESIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 224
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const-string v13, "RG_NEW_ZEALAND"

    const/16 v14, 0x19

    const/16 v12, 0x1b

    invoke-direct {v0, v13, v14, v12}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NEW_ZEALAND:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 225
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const-string v12, "RG_PERU"

    const/16 v13, 0x1a

    const/16 v14, 0x1c

    invoke-direct {v0, v12, v13, v14}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PERU:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 226
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const-string v12, "RG_RUSSIA"

    const/16 v13, 0x1b

    const/16 v14, 0x1d

    invoke-direct {v0, v12, v13, v14}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_RUSSIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 227
    new-instance v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    const-string v12, "RG_CE_LOW_HIGH"

    const/16 v13, 0x1c

    const/16 v14, 0x1e

    invoke-direct {v0, v12, v13, v14}, Lcom/uhf/api/cls/Reader$Region_Conf;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_CE_LOW_HIGH:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v12, 0x1d

    new-array v12, v12, [Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 198
    sget-object v13, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NONE:Lcom/uhf/api/cls/Reader$Region_Conf;

    aput-object v13, v12, v1

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NA:Lcom/uhf/api/cls/Reader$Region_Conf;

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_EU:Lcom/uhf/api/cls/Reader$Region_Conf;

    aput-object v1, v12, v3

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_EU2:Lcom/uhf/api/cls/Reader$Region_Conf;

    aput-object v1, v12, v5

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_EU3:Lcom/uhf/api/cls/Reader$Region_Conf;

    aput-object v1, v12, v7

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_KR:Lcom/uhf/api/cls/Reader$Region_Conf;

    aput-object v1, v12, v8

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PRC:Lcom/uhf/api/cls/Reader$Region_Conf;

    aput-object v1, v12, v9

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PRC2:Lcom/uhf/api/cls/Reader$Region_Conf;

    aput-object v1, v12, v4

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_OPEN:Lcom/uhf/api/cls/Reader$Region_Conf;

    aput-object v1, v12, v6

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_IN:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0x9

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_JP:Lcom/uhf/api/cls/Reader$Region_Conf;

    aput-object v1, v12, v10

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_CE_HIGH:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0xb

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_HK:Lcom/uhf/api/cls/Reader$Region_Conf;

    aput-object v1, v12, v11

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_TAIWAN:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0xd

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_MALAYSIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0xe

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_SOUTH_AFRICA:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0xf

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_BRAZIL:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0x10

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_THAILAND:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0x11

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_SINGAPORE:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0x12

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_AUSTRALIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0x13

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_URUGUAY:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0x14

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_VIETNAM:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0x15

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_ISRAEL:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0x16

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PHILIPPINES:Lcom/uhf/api/cls/Reader$Region_Conf;

    aput-object v1, v12, v15

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_INDONESIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0x18

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NEW_ZEALAND:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0x19

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PERU:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0x1a

    aput-object v1, v12, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_RUSSIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    const/16 v2, 0x1b

    aput-object v1, v12, v2

    const/16 v1, 0x1c

    aput-object v0, v12, v1

    sput-object v12, Lcom/uhf/api/cls/Reader$Region_Conf;->$VALUES:[Lcom/uhf/api/cls/Reader$Region_Conf;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 230
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 231
    iput p3, p0, Lcom/uhf/api/cls/Reader$Region_Conf;->p_v:I

    return-void
.end method

.method public static valueOf(I)Lcom/uhf/api/cls/Reader$Region_Conf;
    .locals 1

    const/16 v0, 0xa

    if-eq p0, v0, :cond_1

    const/16 v0, 0xff

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    packed-switch p0, :pswitch_data_2

    const/4 p0, 0x0

    return-object p0

    .line 297
    :pswitch_0
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_CE_LOW_HIGH:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 295
    :pswitch_1
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_RUSSIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 293
    :pswitch_2
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PERU:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 291
    :pswitch_3
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NEW_ZEALAND:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 289
    :pswitch_4
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_INDONESIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 287
    :pswitch_5
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PHILIPPINES:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 285
    :pswitch_6
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_ISRAEL:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 283
    :pswitch_7
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_VIETNAM:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 281
    :pswitch_8
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_URUGUAY:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 279
    :pswitch_9
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_AUSTRALIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 277
    :pswitch_a
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_SINGAPORE:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 275
    :pswitch_b
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_THAILAND:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 273
    :pswitch_c
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_BRAZIL:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 271
    :pswitch_d
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_SOUTH_AFRICA:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 269
    :pswitch_e
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_MALAYSIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 267
    :pswitch_f
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_TAIWAN:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 265
    :pswitch_10
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_HK:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 263
    :pswitch_11
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_CE_HIGH:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 249
    :pswitch_12
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_EU3:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 247
    :pswitch_13
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_EU2:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 253
    :pswitch_14
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PRC:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 261
    :pswitch_15
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_JP:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 259
    :pswitch_16
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_IN:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 251
    :pswitch_17
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_KR:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 245
    :pswitch_18
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_EU:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 243
    :pswitch_19
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NA:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 241
    :pswitch_1a
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NONE:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 257
    :cond_0
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_OPEN:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    .line 255
    :cond_1
    sget-object p0, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PRC2:Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xc
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x16
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/uhf/api/cls/Reader$Region_Conf;
    .locals 1

    .line 198
    const-class v0, Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object p0
.end method

.method public static values()[Lcom/uhf/api/cls/Reader$Region_Conf;
    .locals 1

    .line 198
    sget-object v0, Lcom/uhf/api/cls/Reader$Region_Conf;->$VALUES:[Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {v0}, [Lcom/uhf/api/cls/Reader$Region_Conf;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/uhf/api/cls/Reader$Region_Conf;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    .line 235
    iget v0, p0, Lcom/uhf/api/cls/Reader$Region_Conf;->p_v:I

    return v0
.end method
