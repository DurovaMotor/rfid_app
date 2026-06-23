.class Lcom/uhf/bean/DeviceInfo$MySingleton;
.super Ljava/lang/Object;
.source "DeviceInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/bean/DeviceInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MySingleton"
.end annotation


# static fields
.field static final singleton:Lcom/uhf/bean/DeviceInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 10
    new-instance v0, Lcom/uhf/bean/DeviceInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/uhf/bean/DeviceInfo;-><init>(Lcom/uhf/bean/DeviceInfo$1;)V

    sput-object v0, Lcom/uhf/bean/DeviceInfo$MySingleton;->singleton:Lcom/uhf/bean/DeviceInfo;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
