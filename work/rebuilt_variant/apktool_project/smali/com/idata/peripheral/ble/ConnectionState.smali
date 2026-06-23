.class public final enum Lcom/idata/peripheral/ble/ConnectionState;
.super Ljava/lang/Enum;
.source "ConnectionState.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/idata/peripheral/ble/ConnectionState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/idata/peripheral/ble/ConnectionState;

.field public static final enum CONNECTED:Lcom/idata/peripheral/ble/ConnectionState;

.field public static final enum CONNECTING:Lcom/idata/peripheral/ble/ConnectionState;

.field public static final enum DISCONNECTED:Lcom/idata/peripheral/ble/ConnectionState;

.field public static final enum DISCONNECTING:Lcom/idata/peripheral/ble/ConnectionState;


# instance fields
.field public final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 33
    new-instance v0, Lcom/idata/peripheral/ble/ConnectionState;

    const/4 v1, 0x0

    const-string v2, "DISCONNECTED"

    invoke-direct {v0, v2, v1, v1}, Lcom/idata/peripheral/ble/ConnectionState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/idata/peripheral/ble/ConnectionState;->DISCONNECTED:Lcom/idata/peripheral/ble/ConnectionState;

    .line 38
    new-instance v0, Lcom/idata/peripheral/ble/ConnectionState;

    const/4 v2, 0x1

    const-string v3, "CONNECTING"

    invoke-direct {v0, v3, v2, v2}, Lcom/idata/peripheral/ble/ConnectionState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/idata/peripheral/ble/ConnectionState;->CONNECTING:Lcom/idata/peripheral/ble/ConnectionState;

    .line 43
    new-instance v0, Lcom/idata/peripheral/ble/ConnectionState;

    const/4 v3, 0x2

    const-string v4, "CONNECTED"

    invoke-direct {v0, v4, v3, v3}, Lcom/idata/peripheral/ble/ConnectionState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/idata/peripheral/ble/ConnectionState;->CONNECTED:Lcom/idata/peripheral/ble/ConnectionState;

    .line 48
    new-instance v0, Lcom/idata/peripheral/ble/ConnectionState;

    const/4 v4, 0x3

    const-string v5, "DISCONNECTING"

    invoke-direct {v0, v5, v4, v4}, Lcom/idata/peripheral/ble/ConnectionState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/idata/peripheral/ble/ConnectionState;->DISCONNECTING:Lcom/idata/peripheral/ble/ConnectionState;

    const/4 v5, 0x4

    new-array v5, v5, [Lcom/idata/peripheral/ble/ConnectionState;

    .line 29
    sget-object v6, Lcom/idata/peripheral/ble/ConnectionState;->DISCONNECTED:Lcom/idata/peripheral/ble/ConnectionState;

    aput-object v6, v5, v1

    sget-object v1, Lcom/idata/peripheral/ble/ConnectionState;->CONNECTING:Lcom/idata/peripheral/ble/ConnectionState;

    aput-object v1, v5, v2

    sget-object v1, Lcom/idata/peripheral/ble/ConnectionState;->CONNECTED:Lcom/idata/peripheral/ble/ConnectionState;

    aput-object v1, v5, v3

    aput-object v0, v5, v4

    sput-object v5, Lcom/idata/peripheral/ble/ConnectionState;->$VALUES:[Lcom/idata/peripheral/ble/ConnectionState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 50
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 51
    iput p3, p0, Lcom/idata/peripheral/ble/ConnectionState;->value:I

    return-void
.end method

.method public static fromValue(I)Lcom/idata/peripheral/ble/ConnectionState;
    .locals 5

    .line 57
    invoke-static {}, Lcom/idata/peripheral/ble/ConnectionState;->values()[Lcom/idata/peripheral/ble/ConnectionState;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 58
    iget v4, v3, Lcom/idata/peripheral/ble/ConnectionState;->value:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 62
    :cond_1
    sget-object p0, Lcom/idata/peripheral/ble/ConnectionState;->DISCONNECTED:Lcom/idata/peripheral/ble/ConnectionState;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/idata/peripheral/ble/ConnectionState;
    .locals 1

    .line 29
    const-class v0, Lcom/idata/peripheral/ble/ConnectionState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/idata/peripheral/ble/ConnectionState;

    return-object p0
.end method

.method public static values()[Lcom/idata/peripheral/ble/ConnectionState;
    .locals 1

    .line 29
    sget-object v0, Lcom/idata/peripheral/ble/ConnectionState;->$VALUES:[Lcom/idata/peripheral/ble/ConnectionState;

    invoke-virtual {v0}, [Lcom/idata/peripheral/ble/ConnectionState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/idata/peripheral/ble/ConnectionState;

    return-object v0
.end method
