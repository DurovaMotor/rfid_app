.class Lcom/uhf/event/GetRFIDThread$MySingleton;
.super Ljava/lang/Object;
.source "GetRFIDThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/event/GetRFIDThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MySingleton"
.end annotation


# static fields
.field static final instance:Lcom/uhf/event/GetRFIDThread;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 32
    new-instance v0, Lcom/uhf/event/GetRFIDThread;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/uhf/event/GetRFIDThread;-><init>(Lcom/uhf/event/GetRFIDThread$1;)V

    sput-object v0, Lcom/uhf/event/GetRFIDThread$MySingleton;->instance:Lcom/uhf/event/GetRFIDThread;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
