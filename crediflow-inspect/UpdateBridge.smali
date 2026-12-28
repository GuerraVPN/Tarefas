.class public Lbr/com/guerravpn/crediflow/UpdateBridge;
.super Ljava/lang/Object;
.source "UpdateBridge.java"


# static fields
.field private static final APK_MIME:Ljava/lang/String; = "application/vnd.android.package-archive"

.field private static final APK_NAME:Ljava/lang/String; = "CrediFlow-update.apk"

.field private static downloading:Z

.field private static pendingSha:Ljava/lang/String;

.field private static pendingSize:J

.field private static pendingUrl:Ljava/lang/String;


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final webView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/webkit/WebView;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->activity:Landroid/app/Activity;

    .line 45
    iput-object p2, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->webView:Landroid/webkit/WebView;

    .line 46
    return-void
.end method

.method static synthetic access$000(Lbr/com/guerravpn/crediflow/UpdateBridge;)V
    .registers 1

    .line 31
    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/UpdateBridge;->start()V

    return-void
.end method

.method static synthetic access$100(Lbr/com/guerravpn/crediflow/UpdateBridge;Landroid/app/DownloadManager;J)V
    .registers 4

    .line 31
    invoke-direct {p0, p1, p2, p3}, Lbr/com/guerravpn/crediflow/UpdateBridge;->poll(Landroid/app/DownloadManager;J)V

    return-void
.end method

.method static synthetic access$200(Lbr/com/guerravpn/crediflow/UpdateBridge;)Landroid/webkit/WebView;
    .registers 1

    .line 31
    iget-object p0, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->webView:Landroid/webkit/WebView;

    return-object p0
.end method

.method private static canInstall(Landroid/app/Activity;)Z
    .registers 1

    .line 84
    nop

    .line 85
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p0

    if-eqz p0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    .line 84
    :goto_e
    return p0
.end method

.method private static escape(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 316
    const-string v0, "\\"

    const-string v1, "\\\\"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\'"

    const-string v1, "\\\'"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 317
    const-string v0, "\n"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\r"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 316
    return-object p0
.end method

.method private fail(Ljava/lang/String;)V
    .registers 4

    .line 285
    const-class v0, Lbr/com/guerravpn/crediflow/UpdateBridge;

    monitor-enter v0

    .line 286
    const/4 v1, 0x0

    :try_start_4
    sput-boolean v1, Lbr/com/guerravpn/crediflow/UpdateBridge;->downloading:Z

    .line 287
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_b

    .line 288
    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->jsError(Ljava/lang/String;)V

    .line 289
    return-void

    .line 287
    :catchall_b
    move-exception p1

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw p1
.end method

.method private finish(Landroid/app/DownloadManager;J)V
    .registers 8

    .line 218
    :try_start_0
    invoke-virtual {p1, p2, p3}, Landroid/app/DownloadManager;->getUriForDownloadedFile(J)Landroid/net/Uri;

    move-result-object v0

    .line 219
    if-nez v0, :cond_c

    .line 220
    const-string p1, "O arquivo baixado n\u00e3o foi encontrado. Toque em tentar de novo."

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->fail(Ljava/lang/String;)V

    .line 221
    return-void

    .line 224
    :cond_c
    const-class v1, Lbr/com/guerravpn/crediflow/UpdateBridge;

    monitor-enter v1
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_6c

    .line 225
    :try_start_f
    sget-object v2, Lbr/com/guerravpn/crediflow/UpdateBridge;->pendingSha:Ljava/lang/String;

    .line 226
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_69

    .line 227
    const/4 v1, 0x0

    if-eqz v2, :cond_35

    :try_start_15
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_35

    .line 228
    invoke-direct {p0, v0}, Lbr/com/guerravpn/crediflow/UpdateBridge;->sha256(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    .line 229
    if-eqz v3, :cond_27

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_35

    .line 230
    :cond_27
    const/4 v0, 0x1

    new-array v0, v0, [J

    aput-wide p2, v0, v1

    invoke-virtual {p1, v0}, Landroid/app/DownloadManager;->remove([J)I

    .line 231
    const-string p1, "O arquivo baixado n\u00e3o confere com o manifesto e n\u00e3o ser\u00e1 instalado. Toque em tentar de novo."

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->fail(Ljava/lang/String;)V

    .line 233
    return-void

    .line 236
    :cond_35
    const/16 p1, 0x64

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->jsProgress(I)V

    .line 237
    const-string p1, "Download conclu\u00eddo. Abrindo o instalador\u2026"

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->jsStatus(Ljava/lang/String;)V

    .line 238
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.VIEW"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 239
    const-string p2, "application/vnd.android.package-archive"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 240
    const p2, 0x10000001

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 242
    const-class p2, Lbr/com/guerravpn/crediflow/UpdateBridge;

    monitor-enter p2
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_54} :catch_6c

    .line 243
    :try_start_54
    sput-boolean v1, Lbr/com/guerravpn/crediflow/UpdateBridge;->downloading:Z

    .line 244
    const/4 p3, 0x0

    sput-object p3, Lbr/com/guerravpn/crediflow/UpdateBridge;->pendingUrl:Ljava/lang/String;

    .line 245
    sput-object p3, Lbr/com/guerravpn/crediflow/UpdateBridge;->pendingSha:Ljava/lang/String;

    .line 246
    const-wide/16 v0, 0x0

    sput-wide v0, Lbr/com/guerravpn/crediflow/UpdateBridge;->pendingSize:J

    .line 247
    monitor-exit p2
    :try_end_60
    .catchall {:try_start_54 .. :try_end_60} :catchall_66

    .line 248
    :try_start_60
    iget-object p2, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->activity:Landroid/app/Activity;

    invoke-virtual {p2, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_65} :catch_6c

    .line 251
    goto :goto_72

    .line 247
    :catchall_66
    move-exception p1

    :try_start_67
    monitor-exit p2
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_66

    :try_start_68
    throw p1
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_69} :catch_6c

    .line 226
    :catchall_69
    move-exception p1

    :try_start_6a
    monitor-exit v1
    :try_end_6b
    .catchall {:try_start_6a .. :try_end_6b} :catchall_69

    :try_start_6b
    throw p1
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_6b .. :try_end_6c} :catch_6c

    .line 249
    :catch_6c
    move-exception p1

    .line 250
    const-string p1, "N\u00e3o foi poss\u00edvel abrir o instalador. Toque em tentar de novo."

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->fail(Ljava/lang/String;)V

    .line 252
    :goto_72
    return-void
.end method

.method private js(Ljava/lang/String;)V
    .registers 4

    .line 304
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->activity:Landroid/app/Activity;

    new-instance v1, Lbr/com/guerravpn/crediflow/UpdateBridge$3;

    invoke-direct {v1, p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge$3;-><init>(Lbr/com/guerravpn/crediflow/UpdateBridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 313
    return-void
.end method

.method private jsError(Ljava/lang/String;)V
    .registers 4

    .line 296
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.__cfError&&window.__cfError(\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\')"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->js(Ljava/lang/String;)V

    .line 297
    return-void
.end method

.method private jsProgress(I)V
    .registers 4

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.__cfProgress&&window.__cfProgress("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->js(Ljava/lang/String;)V

    .line 293
    return-void
.end method

.method private jsStatus(Ljava/lang/String;)V
    .registers 4

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.__cfStatus&&window.__cfStatus(\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\')"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->js(Ljava/lang/String;)V

    .line 301
    return-void
.end method

.method public static onResume(Landroid/app/Activity;Landroid/webkit/WebView;)V
    .registers 4

    .line 73
    const-class v0, Lbr/com/guerravpn/crediflow/UpdateBridge;

    monitor-enter v0

    .line 74
    :try_start_3
    sget-object v1, Lbr/com/guerravpn/crediflow/UpdateBridge;->pendingUrl:Ljava/lang/String;

    if-eqz v1, :cond_1e

    sget-boolean v1, Lbr/com/guerravpn/crediflow/UpdateBridge;->downloading:Z

    if-nez v1, :cond_1e

    if-nez p1, :cond_e

    goto :goto_1e

    .line 77
    :cond_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_20

    .line 78
    invoke-static {p0}, Lbr/com/guerravpn/crediflow/UpdateBridge;->canInstall(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 79
    new-instance v0, Lbr/com/guerravpn/crediflow/UpdateBridge;

    invoke-direct {v0, p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;-><init>(Landroid/app/Activity;Landroid/webkit/WebView;)V

    invoke-direct {v0}, Lbr/com/guerravpn/crediflow/UpdateBridge;->start()V

    .line 81
    :cond_1d
    return-void

    .line 75
    :cond_1e
    :goto_1e
    :try_start_1e
    monitor-exit v0

    return-void

    .line 77
    :catchall_20
    move-exception p0

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1e .. :try_end_22} :catchall_20

    throw p0
.end method

.method private poll(Landroid/app/DownloadManager;J)V
    .registers 14

    .line 162
    nop

    .line 164
    const/4 v0, 0x0

    const/4 v1, -0x1

    move v2, v0

    :goto_4
    const/16 v3, 0x7d0

    if-ge v2, v3, :cond_a6

    .line 165
    :try_start_8
    new-instance v3, Landroid/app/DownloadManager$Query;

    invoke-direct {v3}, Landroid/app/DownloadManager$Query;-><init>()V

    const/4 v4, 0x1

    new-array v4, v4, [J

    aput-wide p2, v4, v0

    invoke-virtual {v3, v4}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v3

    .line 166
    if-eqz v3, :cond_9b

    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-nez v4, :cond_24

    goto/16 :goto_9b

    .line 173
    :cond_24
    const-string v4, "status"

    .line 174
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 173
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 175
    const-string v5, "bytes_so_far"

    .line 176
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 175
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    .line 177
    const-string v7, "total_size"

    .line 178
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    .line 177
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 179
    const-string v9, "reason"

    .line 180
    invoke-interface {v3, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    .line 179
    invoke-interface {v3, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    .line 181
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 183
    const/16 v3, 0x8

    if-ne v4, v3, :cond_57

    .line 184
    invoke-direct {p0, p1, p2, p3}, Lbr/com/guerravpn/crediflow/UpdateBridge;->finish(Landroid/app/DownloadManager;J)V

    .line 185
    return-void

    .line 187
    :cond_57
    const/16 v3, 0x10

    if-ne v4, v3, :cond_6b

    .line 188
    const/16 p1, 0x3ee

    if-ne v9, p1, :cond_65

    .line 189
    const-string p1, "Espa\u00e7o insuficiente para baixar a atualiza\u00e7\u00e3o. Libere espa\u00e7o e toque em tentar de novo."

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->fail(Ljava/lang/String;)V

    goto :goto_6a

    .line 192
    :cond_65
    const-string p1, "O download falhou. Verifique a internet e toque em tentar de novo."

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->fail(Ljava/lang/String;)V

    .line 194
    :goto_6a
    return-void

    .line 196
    :cond_6b
    const-wide/16 v3, 0x0

    cmp-long v9, v7, v3

    if-gtz v9, :cond_7c

    .line 197
    const-class v7, Lbr/com/guerravpn/crediflow/UpdateBridge;

    monitor-enter v7
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_74} :catch_ac

    .line 198
    :try_start_74
    sget-wide v8, Lbr/com/guerravpn/crediflow/UpdateBridge;->pendingSize:J

    .line 199
    monitor-exit v7

    move-wide v7, v8

    goto :goto_7c

    :catchall_79
    move-exception p1

    monitor-exit v7
    :try_end_7b
    .catchall {:try_start_74 .. :try_end_7b} :catchall_79

    :try_start_7b
    throw p1

    .line 201
    :cond_7c
    :goto_7c
    cmp-long v3, v7, v3

    if-lez v3, :cond_92

    .line 202
    const-wide/16 v3, 0x64

    mul-long/2addr v5, v3

    div-long/2addr v5, v7

    const-wide/16 v3, 0x63

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    .line 203
    if-eq v3, v1, :cond_92

    .line 204
    nop

    .line 205
    invoke-direct {p0, v3}, Lbr/com/guerravpn/crediflow/UpdateBridge;->jsProgress(I)V

    move v1, v3

    .line 208
    :cond_92
    const-wide/16 v3, 0x12c

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 164
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_4

    .line 167
    :cond_9b
    :goto_9b
    if-eqz v3, :cond_a0

    .line 168
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 170
    :cond_a0
    const-string p1, "O download foi interrompido. Toque em tentar de novo."

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->fail(Ljava/lang/String;)V

    .line 171
    return-void

    .line 210
    :cond_a6
    const-string p1, "O download demorou demais e foi interrompido. Toque em tentar de novo."

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->fail(Ljava/lang/String;)V
    :try_end_ab
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_ab} :catch_ac

    .line 213
    goto :goto_b2

    .line 211
    :catch_ac
    move-exception p1

    .line 212
    const-string p1, "O download foi interrompido. Toque em tentar de novo."

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->fail(Ljava/lang/String;)V

    .line 214
    :goto_b2
    return-void
.end method

.method private sha256(Landroid/net/Uri;)Ljava/lang/String;
    .registers 12

    .line 255
    nop

    .line 257
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_c} :catch_6e
    .catchall {:try_start_2 .. :try_end_c} :catchall_62

    .line 258
    if-nez p1, :cond_17

    .line 259
    nop

    .line 275
    if-eqz p1, :cond_16

    .line 277
    :try_start_11
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_14} :catch_15

    .line 279
    goto :goto_16

    .line 278
    :catch_15
    move-exception p1

    .line 259
    :cond_16
    :goto_16
    return-object v0

    .line 261
    :cond_17
    :try_start_17
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 262
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 264
    :goto_21
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, 0x0

    if-lez v3, :cond_2c

    .line 265
    invoke-virtual {v1, v2, v4, v3}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_21

    .line 267
    :cond_2c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 268
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    array-length v3, v1

    move v5, v4

    :goto_37
    if-ge v5, v3, :cond_52

    aget-byte v6, v1, v5

    .line 269
    const-string v7, "%02x"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    and-int/lit16 v6, v6, 0xff

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v8, v4

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    add-int/lit8 v5, v5, 0x1

    goto :goto_37

    .line 271
    :cond_52
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_56} :catch_60
    .catchall {:try_start_17 .. :try_end_56} :catchall_5e

    .line 275
    if-eqz p1, :cond_5d

    .line 277
    :try_start_58
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_5b} :catch_5c

    .line 279
    goto :goto_5d

    .line 278
    :catch_5c
    move-exception p1

    .line 271
    :cond_5d
    :goto_5d
    return-object v0

    .line 275
    :catchall_5e
    move-exception v0

    goto :goto_66

    .line 272
    :catch_60
    move-exception v1

    goto :goto_70

    .line 275
    :catchall_62
    move-exception p1

    move-object v9, v0

    move-object v0, p1

    move-object p1, v9

    :goto_66
    if-eqz p1, :cond_6d

    .line 277
    :try_start_68
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_6b} :catch_6c

    .line 279
    goto :goto_6d

    .line 278
    :catch_6c
    move-exception p1

    .line 281
    :cond_6d
    :goto_6d
    throw v0

    .line 272
    :catch_6e
    move-exception p1

    move-object p1, v0

    .line 273
    :goto_70
    nop

    .line 275
    if-eqz p1, :cond_78

    .line 277
    :try_start_73
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_73 .. :try_end_76} :catch_77

    .line 279
    goto :goto_78

    .line 278
    :catch_77
    move-exception p1

    .line 273
    :cond_78
    :goto_78
    return-object v0
.end method

.method private start()V
    .registers 11

    .line 91
    const-class v0, Lbr/com/guerravpn/crediflow/UpdateBridge;

    monitor-enter v0

    .line 92
    :try_start_3
    sget-boolean v1, Lbr/com/guerravpn/crediflow/UpdateBridge;->downloading:Z

    if-nez v1, :cond_fa

    sget-object v1, Lbr/com/guerravpn/crediflow/UpdateBridge;->pendingUrl:Ljava/lang/String;

    if-nez v1, :cond_d

    goto/16 :goto_fa

    .line 95
    :cond_d
    nop

    .line 96
    sget-wide v2, Lbr/com/guerravpn/crediflow/UpdateBridge;->pendingSize:J

    .line 97
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_fc

    .line 99
    const/4 v0, 0x0

    :try_start_12
    iget-object v4, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->activity:Landroid/app/Activity;

    invoke-static {v4}, Lbr/com/guerravpn/crediflow/UpdateBridge;->canInstall(Landroid/app/Activity;)Z

    move-result v4

    if-nez v4, :cond_57

    .line 100
    const-string v1, "Autorize o CrediFlow a instalar aplicativos e volte para esta tela. O download continua sozinho."

    invoke-direct {p0, v1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->jsStatus(Ljava/lang/String;)V

    .line 102
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->activity:Landroid/app/Activity;

    .line 103
    invoke-virtual {v4}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_43} :catch_ea

    .line 105
    :try_start_43
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->activity:Landroid/app/Activity;

    invoke-virtual {v2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_48} :catch_49

    .line 108
    goto :goto_56

    .line 106
    :catch_49
    move-exception v1

    .line 107
    :try_start_4a
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->activity:Landroid/app/Activity;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 109
    :goto_56
    return-void

    .line 112
    :cond_57
    iget-object v4, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->activity:Landroid/app/Activity;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/app/Activity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    .line 113
    if-nez v4, :cond_66

    .line 114
    const-string v1, "N\u00e3o foi poss\u00edvel preparar o download neste aparelho."

    invoke-direct {p0, v1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->jsError(Ljava/lang/String;)V

    .line 115
    return-void

    .line 117
    :cond_66
    const-wide/16 v6, 0x0

    cmp-long v6, v2, v6

    if-lez v6, :cond_87

    .line 118
    new-instance v6, Landroid/os/StatFs;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v6

    .line 119
    const-wide/32 v8, 0x100000

    add-long/2addr v2, v8

    cmp-long v2, v6, v2

    if-gez v2, :cond_87

    .line 120
    const-string v1, "Espa\u00e7o insuficiente para baixar a atualiza\u00e7\u00e3o. Libere espa\u00e7o e toque em tentar de novo."

    invoke-direct {p0, v1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->jsError(Ljava/lang/String;)V

    .line 122
    return-void

    .line 125
    :cond_87
    new-instance v2, Ljava/io/File;

    const-string v3, "CrediFlow-update.apk"

    invoke-direct {v2, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 126
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_97

    .line 127
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 130
    :cond_97
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->activity:Landroid/app/Activity;

    const-string v3, "download"

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/DownloadManager;

    .line 131
    if-nez v2, :cond_a9

    .line 132
    const-string v1, "N\u00e3o foi poss\u00edvel iniciar o download neste aparelho."

    invoke-direct {p0, v1}, Lbr/com/guerravpn/crediflow/UpdateBridge;->jsError(Ljava/lang/String;)V

    .line 133
    return-void

    .line 135
    :cond_a9
    new-instance v3, Landroid/app/DownloadManager$Request;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v3, v1}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 136
    const-string v1, "CrediFlow"

    invoke-virtual {v3, v1}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 137
    const-string v1, "Baixando atualiza\u00e7\u00e3o"

    invoke-virtual {v3, v1}, Landroid/app/DownloadManager$Request;->setDescription(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 138
    const-string v1, "application/vnd.android.package-archive"

    invoke-virtual {v3, v1}, Landroid/app/DownloadManager$Request;->setMimeType(Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 139
    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    .line 141
    iget-object v4, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->activity:Landroid/app/Activity;

    const-string v6, "CrediFlow-update.apk"

    invoke-virtual {v3, v4, v5, v6}, Landroid/app/DownloadManager$Request;->setDestinationInExternalFilesDir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 142
    invoke-virtual {v2, v3}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide v3

    .line 143
    const-class v5, Lbr/com/guerravpn/crediflow/UpdateBridge;

    monitor-enter v5
    :try_end_d3
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_d3} :catch_ea

    .line 144
    :try_start_d3
    sput-boolean v1, Lbr/com/guerravpn/crediflow/UpdateBridge;->downloading:Z

    .line 145
    monitor-exit v5
    :try_end_d6
    .catchall {:try_start_d3 .. :try_end_d6} :catchall_e7

    .line 146
    :try_start_d6
    invoke-direct {p0, v0}, Lbr/com/guerravpn/crediflow/UpdateBridge;->jsProgress(I)V

    .line 147
    new-instance v1, Ljava/lang/Thread;

    new-instance v5, Lbr/com/guerravpn/crediflow/UpdateBridge$2;

    invoke-direct {v5, p0, v2, v3, v4}, Lbr/com/guerravpn/crediflow/UpdateBridge$2;-><init>(Lbr/com/guerravpn/crediflow/UpdateBridge;Landroid/app/DownloadManager;J)V

    invoke-direct {v1, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 152
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_e6
    .catch Ljava/lang/Exception; {:try_start_d6 .. :try_end_e6} :catch_ea

    .line 158
    goto :goto_f6

    .line 145
    :catchall_e7
    move-exception v1

    :try_start_e8
    monitor-exit v5
    :try_end_e9
    .catchall {:try_start_e8 .. :try_end_e9} :catchall_e7

    :try_start_e9
    throw v1
    :try_end_ea
    .catch Ljava/lang/Exception; {:try_start_e9 .. :try_end_ea} :catch_ea

    .line 153
    :catch_ea
    move-exception v1

    .line 154
    const-class v1, Lbr/com/guerravpn/crediflow/UpdateBridge;

    monitor-enter v1

    .line 155
    :try_start_ee
    sput-boolean v0, Lbr/com/guerravpn/crediflow/UpdateBridge;->downloading:Z

    .line 156
    monitor-exit v1
    :try_end_f1
    .catchall {:try_start_ee .. :try_end_f1} :catchall_f7

    .line 157
    const-string v0, "N\u00e3o foi poss\u00edvel iniciar o download. Verifique a internet e tente de novo."

    invoke-direct {p0, v0}, Lbr/com/guerravpn/crediflow/UpdateBridge;->jsError(Ljava/lang/String;)V

    .line 159
    :goto_f6
    return-void

    .line 156
    :catchall_f7
    move-exception v0

    :try_start_f8
    monitor-exit v1
    :try_end_f9
    .catchall {:try_start_f8 .. :try_end_f9} :catchall_f7

    throw v0

    .line 93
    :cond_fa
    :goto_fa
    :try_start_fa
    monitor-exit v0

    return-void

    .line 97
    :catchall_fc
    move-exception v1

    monitor-exit v0
    :try_end_fe
    .catchall {:try_start_fa .. :try_end_fe} :catchall_fc

    throw v1
.end method


# virtual methods
.method public download(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 50
    nop

    .line 52
    if-nez p3, :cond_6

    :try_start_3
    const-string p3, "0"

    goto :goto_a

    :cond_6
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    :goto_a
    invoke-static {p3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_e} :catch_f

    .line 54
    goto :goto_12

    .line 53
    :catch_f
    move-exception p3

    const-wide/16 v0, 0x0

    .line 55
    :goto_12
    const-class p3, Lbr/com/guerravpn/crediflow/UpdateBridge;

    monitor-enter p3

    .line 56
    :try_start_15
    sget-boolean v2, Lbr/com/guerravpn/crediflow/UpdateBridge;->downloading:Z

    if-eqz v2, :cond_1b

    .line 57
    monitor-exit p3

    return-void

    .line 59
    :cond_1b
    sput-object p1, Lbr/com/guerravpn/crediflow/UpdateBridge;->pendingUrl:Ljava/lang/String;

    .line 60
    if-nez p2, :cond_22

    const-string p1, ""

    goto :goto_26

    :cond_22
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_26
    sput-object p1, Lbr/com/guerravpn/crediflow/UpdateBridge;->pendingSha:Ljava/lang/String;

    .line 61
    sput-wide v0, Lbr/com/guerravpn/crediflow/UpdateBridge;->pendingSize:J

    .line 62
    monitor-exit p3
    :try_end_2b
    .catchall {:try_start_15 .. :try_end_2b} :catchall_36

    .line 63
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/UpdateBridge;->activity:Landroid/app/Activity;

    new-instance p2, Lbr/com/guerravpn/crediflow/UpdateBridge$1;

    invoke-direct {p2, p0}, Lbr/com/guerravpn/crediflow/UpdateBridge$1;-><init>(Lbr/com/guerravpn/crediflow/UpdateBridge;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 69
    return-void

    .line 62
    :catchall_36
    move-exception p1

    :try_start_37
    monitor-exit p3
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    throw p1
.end method
