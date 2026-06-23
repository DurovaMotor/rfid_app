.class Lcom/uhf/util/ThreadUtil$MySingleton;
.super Ljava/lang/Object;
.source "ThreadUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/util/ThreadUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MySingleton"
.end annotation


# static fields
.field static final instance:Lcom/uhf/util/ThreadUtil;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 25
    new-instance v0, Lcom/uhf/util/ThreadUtil;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/uhf/util/ThreadUtil;-><init>(Lcom/uhf/util/ThreadUtil$1;)V

    sput-object v0, Lcom/uhf/util/ThreadUtil$MySingleton;->instance:Lcom/uhf/util/ThreadUtil;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
