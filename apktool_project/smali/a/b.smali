.class public La/b;
.super Ljava/lang/Thread;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        La/b$a;
    }
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/io/InputStream;

.field private c:La/b$a;

.field private d:Ljava/lang/String;

.field private e:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private f:Z

.field private g:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;La/b$a;)V
    .locals 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-object v0, p0, La/b;->b:Ljava/io/InputStream;

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, La/b;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 23
    iput-boolean v1, p0, La/b;->f:Z

    .line 24
    iput v1, p0, La/b;->g:I

    .line 27
    iput-object p1, p0, La/b;->a:Landroid/content/Context;

    .line 28
    iput-object p2, p0, La/b;->d:Ljava/lang/String;

    .line 29
    iput-object p3, p0, La/b;->c:La/b$a;

    return-void
.end method

.method private d()V
    .locals 2

    .line 108
    iget-object v0, p0, La/b;->b:Ljava/io/InputStream;

    if-nez v0, :cond_0

    .line 110
    :try_start_0
    iget-object v0, p0, La/b;->a:Landroid/content/Context;

    iget-object v1, p0, La/b;->d:Ljava/lang/String;

    invoke-static {v0, v1}, La/h;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, La/b;->b:Ljava/io/InputStream;

    .line 111
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    iput v0, p0, La/b;->g:I

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fileByteSize = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, La/b;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La/d;->a(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 114
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private e()V
    .locals 1

    .line 120
    iget-object v0, p0, La/b;->b:Ljava/io/InputStream;

    if-eqz v0, :cond_0

    .line 122
    :try_start_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    const/4 v0, 0x0

    .line 123
    iput-object v0, p0, La/b;->b:Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 125
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private f()V
    .locals 2

    const/4 v0, 0x0

    .line 101
    iput-boolean v0, p0, La/b;->f:Z

    .line 102
    iget-object v1, p0, La/b;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 103
    iput v0, p0, La/b;->g:I

    .line 104
    invoke-direct {p0}, La/b;->e()V

    return-void
.end method

.method private g()V
    .locals 5

    .line 49
    invoke-direct {p0}, La/b;->d()V

    const/16 v0, 0x400

    new-array v0, v0, [B

    .line 53
    iget-object v1, p0, La/b;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 54
    iput-boolean v2, p0, La/b;->f:Z

    .line 55
    :goto_0
    iget-boolean v1, p0, La/b;->f:Z

    if-eqz v1, :cond_3

    .line 57
    iget-object v1, p0, La/b;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_0

    const-wide/16 v3, 0x64

    .line 61
    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 63
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 68
    :cond_0
    iget-object v1, p0, La/b;->b:Ljava/io/InputStream;

    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_1

    .line 69
    iget-object v0, p0, La/b;->c:La/b$a;

    if-eqz v0, :cond_3

    .line 70
    invoke-direct {p0}, La/b;->f()V

    .line 71
    iget-object v0, p0, La/b;->c:La/b$a;

    invoke-interface {v0}, La/b$a;->a()V

    goto :goto_1

    .line 76
    :cond_1
    invoke-static {v0, v1, v2}, La/h;->a([BIB)[B

    move-result-object v1

    .line 78
    iget-object v3, p0, La/b;->c:La/b$a;

    if-eqz v3, :cond_2

    .line 79
    invoke-interface {v3, v1}, La/b$a;->a([B)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    int-to-byte v2, v2

    .line 83
    iget-object v1, p0, La/b;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    .line 33
    iget v0, p0, La/b;->g:I

    if-eqz v0, :cond_0

    iget-object v0, p0, La/b;->b:Ljava/io/InputStream;

    if-nez v0, :cond_1

    .line 34
    :cond_0
    invoke-direct {p0}, La/b;->d()V

    .line 36
    :cond_1
    iget v0, p0, La/b;->g:I

    return v0
.end method

.method public b()V
    .locals 2

    .line 92
    iget-object v0, p0, La/b;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public c()V
    .locals 1

    .line 96
    invoke-direct {p0}, La/b;->f()V

    const/4 v0, 0x0

    .line 97
    iput-object v0, p0, La/b;->c:La/b$a;

    return-void
.end method

.method public run()V
    .locals 1

    .line 42
    :try_start_0
    invoke-direct {p0}, La/b;->g()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 44
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method
