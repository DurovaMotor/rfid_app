.class public La/f$b;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = La/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:La/g;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 345
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(La/g;)La/f$b;
    .locals 0

    .line 373
    iput-object p1, p0, La/f$b;->d:La/g;

    return-object p0
.end method

.method public a(Landroid/content/Context;)La/f$b;
    .locals 0

    .line 353
    iput-object p1, p0, La/f$b;->a:Landroid/content/Context;

    return-object p0
.end method

.method public a(Ljava/lang/String;)La/f$b;
    .locals 0

    return-object p0
.end method

.method public a()La/f;
    .locals 5

    .line 378
    new-instance v0, La/f;

    iget-object v1, p0, La/f$b;->a:Landroid/content/Context;

    iget-object v2, p0, La/f$b;->b:Ljava/lang/String;

    iget-object v3, p0, La/f$b;->c:Ljava/lang/String;

    iget-object v4, p0, La/f$b;->d:La/g;

    invoke-direct {v0, v1, v2, v3, v4}, La/f;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;La/g;)V

    return-object v0
.end method

.method public b(Ljava/lang/String;)La/f$b;
    .locals 0

    .line 363
    iput-object p1, p0, La/f$b;->c:Ljava/lang/String;

    return-object p0
.end method

.method public c(Ljava/lang/String;)La/f$b;
    .locals 0

    .line 358
    iput-object p1, p0, La/f$b;->b:Ljava/lang/String;

    return-object p0
.end method
