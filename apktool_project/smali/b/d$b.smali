.class Lb/d$b;
.super Ljava/lang/Thread;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lb/d;


# direct methods
.method private constructor <init>(Lb/d;)V
    .locals 0

    .line 220
    iput-object p1, p0, Lb/d$b;->a:Lb/d;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lb/d;Lb/c;)V
    .locals 0

    .line 219
    invoke-direct {p0, p1}, Lb/d$b;-><init>(Lb/d;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 224
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 225
    :cond_0
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_3

    .line 227
    :try_start_0
    iget-object v0, p0, Lb/d$b;->a:Lb/d;

    invoke-static {v0}, Lb/d;->a(Lb/d;)Ljava/io/InputStream;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 230
    :cond_1
    iget-object v0, p0, Lb/d$b;->a:Lb/d;

    iget-object v1, p0, Lb/d$b;->a:Lb/d;

    invoke-static {v1}, Lb/d;->a(Lb/d;)Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result v1

    invoke-static {v0, v1}, Lb/d;->a(Lb/d;I)I

    .line 231
    iget-object v0, p0, Lb/d$b;->a:Lb/d;

    invoke-static {v0}, Lb/d;->b(Lb/d;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 232
    iget-object v0, p0, Lb/d$b;->a:Lb/d;

    invoke-static {v0}, Lb/d;->b(Lb/d;)I

    move-result v0

    new-array v0, v0, [B

    .line 233
    iget-object v1, p0, Lb/d$b;->a:Lb/d;

    iget-object v2, p0, Lb/d$b;->a:Lb/d;

    invoke-static {v2}, Lb/d;->a(Lb/d;)Ljava/io/InputStream;

    move-result-object v2

    const/4 v3, 0x0

    iget-object v4, p0, Lb/d$b;->a:Lb/d;

    invoke-static {v4}, Lb/d;->b(Lb/d;)I

    move-result v4

    invoke-virtual {v2, v0, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    invoke-static {v1, v2}, Lb/d;->a(Lb/d;I)I

    .line 234
    iget-object v1, p0, Lb/d$b;->a:Lb/d;

    invoke-static {v1}, Lb/d;->b(Lb/d;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v1, :cond_0

    const-string v1, "\u521d\u59cb"

    .line 235
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Data: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lb/a;->a([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    iget-object v1, p0, Lb/d$b;->a:Lb/d;

    invoke-static {v1}, Lb/d;->c(Lb/d;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 237
    iget-object v1, p0, Lb/d$b;->a:Lb/d;

    invoke-static {v1}, Lb/d;->d(Lb/d;)La/f;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 238
    iget-object v1, p0, Lb/d$b;->a:Lb/d;

    invoke-static {v1}, Lb/d;->d(Lb/d;)La/f;

    move-result-object v1

    invoke-virtual {v1, v0}, La/f;->b([B)V

    goto :goto_0

    .line 242
    :cond_2
    iget-object v1, p0, Lb/d$b;->a:Lb/d;

    invoke-static {v1, v0}, Lb/d;->a(Lb/d;[B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    .line 249
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "error"

    invoke-static {v2, v1}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    return-void
.end method
