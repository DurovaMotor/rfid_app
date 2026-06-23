.class synthetic Lcom/uhf/base/UHFManager$1;
.super Ljava/lang/Object;
.source "UHFManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/base/UHFManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$uhf$base$UHFModuleType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 109
    invoke-static {}, Lcom/uhf/base/UHFModuleType;->values()[Lcom/uhf/base/UHFModuleType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/uhf/base/UHFManager$1;->$SwitchMap$com$uhf$base$UHFModuleType:[I

    :try_start_0
    sget-object v1, Lcom/uhf/base/UHFModuleType;->UM_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-virtual {v1}, Lcom/uhf/base/UHFModuleType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/uhf/base/UHFManager$1;->$SwitchMap$com$uhf$base$UHFModuleType:[I

    sget-object v1, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-virtual {v1}, Lcom/uhf/base/UHFModuleType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/uhf/base/UHFManager$1;->$SwitchMap$com$uhf$base$UHFModuleType:[I

    sget-object v1, Lcom/uhf/base/UHFModuleType;->RM_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-virtual {v1}, Lcom/uhf/base/UHFModuleType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lcom/uhf/base/UHFManager$1;->$SwitchMap$com$uhf$base$UHFModuleType:[I

    sget-object v1, Lcom/uhf/base/UHFModuleType;->GX_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-virtual {v1}, Lcom/uhf/base/UHFModuleType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method
