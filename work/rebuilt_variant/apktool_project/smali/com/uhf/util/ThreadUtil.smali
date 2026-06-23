.class public Lcom/uhf/util/ThreadUtil;
.super Ljava/lang/Object;
.source "ThreadUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/uhf/util/ThreadUtil$MySingleton;
    }
.end annotation


# instance fields
.field private executors:Ljava/util/concurrent/ExecutorService;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 17
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/util/ThreadUtil;->executors:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method synthetic constructor <init>(Lcom/uhf/util/ThreadUtil$1;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/uhf/util/ThreadUtil;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/uhf/util/ThreadUtil;
    .locals 1

    .line 21
    sget-object v0, Lcom/uhf/util/ThreadUtil$MySingleton;->instance:Lcom/uhf/util/ThreadUtil;

    return-object v0
.end method


# virtual methods
.method public getExService()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/uhf/util/ThreadUtil;->executors:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method
