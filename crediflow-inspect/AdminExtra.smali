.class public Lbr/com/guerravpn/crediflow/AdminExtra;
.super Ljava/lang/Object;
.source "AdminExtra.java"


# static fields
.field private static final AMBER:I

.field private static final BLUE:I

.field private static final CARD:I

.field private static final GREEN:I

.field private static final MUTED:I

.field private static final NAVY:I

.field private static final PT:Ljava/util/Locale;

.field private static final RED:I


# instance fields
.field private final act:Lbr/com/guerravpn/crediflow/MainActivityV06;

.field private final ui:Lbr/com/guerravpn/crediflow/Ui;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 42
    const/16 v0, 0x14

    const/16 v1, 0x26

    const/4 v2, 0x6

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lbr/com/guerravpn/crediflow/AdminExtra;->NAVY:I

    .line 43
    const/16 v0, 0x29

    const/16 v1, 0x45

    const/16 v2, 0x10

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lbr/com/guerravpn/crediflow/AdminExtra;->CARD:I

    .line 44
    const/16 v0, 0xd6

    const/16 v1, 0x8d

    const/16 v2, 0x58

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lbr/com/guerravpn/crediflow/AdminExtra;->GREEN:I

    .line 45
    const/16 v0, 0x23

    const/16 v1, 0x87

    const/16 v2, 0xff

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lbr/com/guerravpn/crediflow/AdminExtra;->BLUE:I

    .line 46
    const/16 v0, 0xb8

    const/16 v1, 0xcd

    const/16 v3, 0xa9

    invoke-static {v3, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lbr/com/guerravpn/crediflow/AdminExtra;->MUTED:I

    .line 47
    const/16 v0, 0xd1

    const/16 v1, 0x66

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lbr/com/guerravpn/crediflow/AdminExtra;->AMBER:I

    .line 48
    const/16 v0, 0x9b

    const/16 v1, 0xaa

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lbr/com/guerravpn/crediflow/AdminExtra;->RED:I

    .line 49
    new-instance v0, Ljava/util/Locale;

    const-string v1, "pt"

    const-string v2, "BR"

    invoke-direct {v0, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lbr/com/guerravpn/crediflow/AdminExtra;->PT:Ljava/util/Locale;

    return-void
.end method

.method private constructor <init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V
    .registers 3

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    .line 56
    iget-object v0, p1, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    if-eqz v0, :cond_c

    iget-object p1, p1, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    goto :goto_12

    :cond_c
    new-instance v0, Lbr/com/guerravpn/crediflow/Ui;

    invoke-direct {v0, p1}, Lbr/com/guerravpn/crediflow/Ui;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    move-object p1, v0

    :goto_12
    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    .line 57
    return-void
.end method

.method private confirmGroup(Ljava/util/List;D)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;D)V"
        }
    .end annotation

    .line 230
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 231
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_11

    const-string v1, "Confirmar todos?"

    goto :goto_13

    :cond_11
    const-string v1, "Confirmar pagamento?"

    :goto_13
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Confirme somente se o Pix de "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 232
    invoke-static {p2, p3}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " e o comprovante estiverem corretos. "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 234
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    if-le p3, v2, :cond_4e

    .line 235
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, " empr\u00e9stimos ser\u00e3o quitados de uma vez."

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_50

    .line 236
    :cond_4e
    const-string p3, "O empr\u00e9stimo ser\u00e1 encerrado."

    :goto_50
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 232
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 237
    const-string p3, "Cancelar"

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p3, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda25;

    invoke-direct {p3, p0, p1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda25;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/util/List;)V

    .line 238
    const-string p1, "Confirmar"

    invoke-virtual {p2, p1, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 278
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 279
    return-void
.end method

.method private static csvCell(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 599
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 600
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\"\""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static dateOnly(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 540
    invoke-static {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->parseDate(Ljava/lang/String;)J

    move-result-wide v0

    .line 541
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_f

    if-nez p0, :cond_e

    const-string p0, ""

    :cond_e
    return-object p0

    .line 542
    :cond_f
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v2, "dd/MM/yyyy"

    sget-object v3, Lbr/com/guerravpn/crediflow/AdminExtra;->PT:Ljava/util/Locale;

    invoke-direct {p0, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 543
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 544
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static dateTime(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 532
    invoke-static {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->parseDate(Ljava/lang/String;)J

    move-result-wide v0

    .line 533
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_f

    if-nez p0, :cond_e

    const-string p0, ""

    :cond_e
    return-object p0

    .line 534
    :cond_f
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v2, "dd/MM/yyyy HH:mm"

    sget-object v3, Lbr/com/guerravpn/crediflow/AdminExtra;->PT:Ljava/util/Locale;

    invoke-direct {p0, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 535
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 536
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private exportCsv()V
    .registers 4

    .line 471
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    const-string v1, "Gerando relat\u00f3rio..."

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 472
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda8;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 498
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 499
    return-void
.end method

.method private getArray(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 520
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-object v0, v0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {p1, v0}, Lbr/com/guerravpn/crediflow/Api;->get(Ljava/lang/String;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object p1

    .line 521
    if-eqz p1, :cond_1c

    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_17

    goto :goto_1c

    .line 524
    :cond_17
    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object p1

    return-object p1

    .line 522
    :cond_1c
    :goto_1c
    new-instance v0, Ljava/lang/Exception;

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->errorMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_27

    :cond_25
    const-string p1, "sem resposta"

    :goto_27
    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inject(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V
    .registers 3

    .line 62
    :try_start_0
    new-instance v0, Lbr/com/guerravpn/crediflow/AdminExtra;

    invoke-direct {v0, p0}, Lbr/com/guerravpn/crediflow/AdminExtra;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    invoke-direct {v0, p1}, Lbr/com/guerravpn/crediflow/AdminExtra;->injectInto(Landroid/widget/LinearLayout;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    .line 65
    goto :goto_a

    .line 63
    :catch_9
    move-exception p0

    .line 66
    :goto_a
    return-void
.end method

.method private injectInto(Landroid/widget/LinearLayout;)V
    .registers 6

    .line 69
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 70
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Resumo financeiro"

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 71
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Carregando valores..."

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 72
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    invoke-direct {p0, v0, v1}, Lbr/com/guerravpn/crediflow/AdminExtra;->loadSummary(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 75
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 76
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Clientes e confer\u00eancia"

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 77
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda10;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    const-string v3, "Clientes"

    invoke-virtual {v1, v3, v2}, Lbr/com/guerravpn/crediflow/Ui;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda11;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    const-string v3, "Comprovantes pendentes"

    invoke-virtual {v1, v3, v2}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 79
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda12;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    const-string v3, "Relat\u00f3rios de erro do app"

    invoke-virtual {v1, v3, v2}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda13;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    const-string v3, "Exportar relat\u00f3rio CSV"

    invoke-virtual {v1, v3, v2}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    return-void
.end method

.method static synthetic lambda$loadSummary$4(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 2

    .line 112
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showClientDetail$18(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 2

    .line 425
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showClients$14([Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 4

    .line 301
    sget-object p3, Lbr/com/guerravpn/crediflow/AdminExtra;->PT:Ljava/util/Locale;

    invoke-virtual {p1, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    aput-object p1, p0, p3

    .line 302
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 303
    return-void
.end method

.method static synthetic lambda$showClients$15(Landroid/widget/TextView;)V
    .registers 2

    .line 337
    const-string v0, "N\u00e3o foi poss\u00edvel carregar os clientes. Verifique a internet."

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showCrashReports$21(Landroid/widget/TextView;)V
    .registers 2

    .line 462
    const-string v0, "N\u00e3o foi poss\u00edvel carregar os relat\u00f3rios de erro."

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showPendingProofs$7(Landroid/widget/TextView;)V
    .registers 2

    .line 182
    const-string v0, "N\u00e3o foi poss\u00edvel carregar os comprovantes. Verifique a internet."

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private loadSummary(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 4

    .line 87
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p2}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda22;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/widget/TextView;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 113
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 114
    return-void
.end method

.method static money(D)Ljava/lang/String;
    .registers 3

    .line 528
    sget-object v0, Lbr/com/guerravpn/crediflow/AdminExtra;->PT:Ljava/util/Locale;

    invoke-static {v0}, Ljava/text/NumberFormat;->getCurrencyInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private page(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 7

    .line 504
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 505
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda9;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->back(Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    .line 509
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v1, v0, p1}, Lbr/com/guerravpn/crediflow/Ui;->eyebrow(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 510
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const/16 v1, 0x1e

    invoke-virtual {p1, v0, p2, v1}, Lbr/com/guerravpn/crediflow/Ui;->title(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    .line 511
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {p1, v0, p3}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 512
    new-instance p1, Landroid/widget/ScrollView;

    iget-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {p1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 513
    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 514
    sget p2, Lbr/com/guerravpn/crediflow/AdminExtra;->NAVY:I

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 515
    iget-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-virtual {p2, p1}, Lbr/com/guerravpn/crediflow/MainActivityV06;->setContentView(Landroid/view/View;)V

    .line 516
    return-object v0
.end method

.method static parseDate(Ljava/lang/String;)J
    .registers 8

    .line 548
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_48

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_48

    .line 549
    :cond_b
    const-string v2, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    const-string v3, "yyyy-MM-dd"

    const-string v4, "yyyy-MM-dd\'T\'HH:mm:ss.SSSXXX"

    const-string v5, "yyyy-MM-dd\'T\'HH:mm:ssXXX"

    const-string v6, "yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'"

    filled-new-array {v4, v5, v6, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 551
    const/4 v3, 0x0

    :goto_1a
    const/4 v4, 0x5

    if-ge v3, v4, :cond_47

    aget-object v4, v2, v3

    .line 553
    :try_start_1f
    new-instance v5, Ljava/text/SimpleDateFormat;

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v5, v4, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 554
    const-string v6, "\'Z\'"

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_37

    const-string v4, "UTC"

    invoke-static {v4}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 555
    :cond_37
    invoke-virtual {v5, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v4

    .line 556
    if-eqz v4, :cond_42

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_41} :catch_43

    return-wide v0

    .line 558
    :cond_42
    goto :goto_44

    .line 557
    :catch_43
    move-exception v4

    .line 551
    :goto_44
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 560
    :cond_47
    return-wide v0

    .line 548
    :cond_48
    :goto_48
    return-wide v0
.end method

.method private renderClients(Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V
    .registers 25

    .line 345
    move-object/from16 v0, p0

    move-object/from16 v1, p5

    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 346
    if-nez p4, :cond_c

    const-string v2, ""

    goto :goto_16

    :cond_c
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lbr/com/guerravpn/crediflow/AdminExtra;->PT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 347
    :goto_16
    nop

    .line 348
    nop

    .line 349
    const/4 v3, 0x0

    move v6, v3

    const-wide/16 v7, 0x0

    :goto_1c
    invoke-virtual/range {p3 .. p3}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v3, v9, :cond_14f

    .line 350
    move-object/from16 v9, p3

    invoke-virtual {v9, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 351
    if-nez v10, :cond_2e

    move-object/from16 p4, v2

    goto/16 :goto_bc

    .line 352
    :cond_2e
    const-string v11, "full_name"

    const-string v12, "Cliente"

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 353
    const-string v12, "phone"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 354
    const-string v13, "email"

    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 355
    const-string v14, "status"

    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 356
    const-string v15, "_late"

    invoke-virtual {v10, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v15

    .line 357
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_82

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lbr/com/guerravpn/crediflow/AdminExtra;->PT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_82

    move-object/from16 p4, v2

    goto :goto_bc

    .line 358
    :cond_82
    const-string v4, "ativos"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "active"

    move-object/from16 p4, v2

    const-string v2, "approved"

    if-eqz v4, :cond_9d

    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9d

    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9d

    goto :goto_bc

    .line 359
    :cond_9d
    const-string v4, "pendentes"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b2

    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b1

    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b2

    :cond_b1
    goto :goto_bc

    .line 360
    :cond_b2
    const-string v2, "atrasados"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c4

    if-nez v15, :cond_c4

    .line 349
    :goto_bc
    move-object/from16 v2, p1

    move-wide/from16 v17, v7

    const-wide/16 v7, 0x0

    goto/16 :goto_147

    .line 361
    :cond_c4
    add-int/lit8 v6, v6, 0x1

    .line 362
    const-string v2, "_open"

    const-wide/16 v4, 0x0

    invoke-virtual {v10, v2, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v17

    add-double v7, v7, v17

    .line 363
    iget-object v4, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v4}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 364
    iget-object v5, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v5, v4, v11}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 365
    iget-object v5, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v17

    if-eqz v17, :cond_e9

    move-object v12, v13

    :cond_e9
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "\nLimite: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 366
    const-string v12, "approved_limit"

    move-wide/from16 v17, v7

    const-wide/16 v7, 0x0

    invoke-virtual {v10, v12, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    invoke-static {v12, v13}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " \u00b7 Em aberto: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 367
    invoke-virtual {v10, v2, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    invoke-static {v12, v13}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, "\nSitua\u00e7\u00e3o: "

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 368
    if-eqz v15, :cond_122

    const-string v11, "Atrasado"

    goto :goto_126

    :cond_122
    invoke-static {v14}, Lbr/com/guerravpn/crediflow/AdminExtra;->statusPt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    :goto_126
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 365
    invoke-virtual {v5, v4, v2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 369
    nop

    .line 370
    iget-object v2, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v5, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda1;

    invoke-direct {v5, v0, v10}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda1;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Lorg/json/JSONObject;)V

    const-string v10, "Ver detalhe e hist\u00f3rico"

    invoke-virtual {v2, v10, v5}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 371
    move-object/from16 v2, p1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 349
    :goto_147
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v2, p4

    move-wide/from16 v7, v17

    goto/16 :goto_1c

    .line 373
    :cond_14f
    move-wide/from16 v17, v7

    if-nez v6, :cond_156

    const-string v1, "Nenhum cliente encontrado."

    goto :goto_177

    .line 374
    :cond_156
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cliente(s) \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static/range {v17 .. v18}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " em aberto"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 373
    :goto_177
    move-object/from16 v2, p2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 375
    return-void
.end method

.method private renderPending(Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;)V
    .registers 16

    .line 189
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 190
    nop

    .line 191
    nop

    .line 192
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move-wide v5, v1

    move v4, v3

    :goto_c
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result v7

    const-string v8, "payoff_amount"

    const-string v9, "submitted_at"

    if-ge v3, v7, :cond_79

    .line 193
    invoke-virtual {p3, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 194
    if-eqz v7, :cond_76

    const-string v10, "status"

    const-string v11, "pending"

    invoke-virtual {v7, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2b

    goto :goto_76

    .line 195
    :cond_2b
    const-string v10, "proof_path"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 196
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_58

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "user_id"

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "|"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 197
    :cond_58
    invoke-interface {v0, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_66

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    :cond_66
    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 199
    invoke-virtual {v7, v8, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    add-double/2addr v5, v7

    .line 200
    add-int/lit8 v4, v4, 0x1

    .line 192
    :cond_76
    :goto_76
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 202
    :cond_79
    if-nez v4, :cond_81

    .line 203
    const-string p1, "Nenhum comprovante pendente. Tudo conferido."

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    return-void

    .line 206
    :cond_81
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v3, " comprovante(s) pendente(s) \u00b7 total "

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-static {v5, v6}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_a7
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_16f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    .line 208
    nop

    .line 209
    nop

    .line 210
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v3, ""

    move-wide v4, v1

    :goto_bc
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    .line 211
    invoke-virtual {v6, v8, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    add-double/2addr v4, v10

    .line 212
    const-string v7, "created_at"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 213
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_e3

    invoke-virtual {v6, v3}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v7

    if-gez v7, :cond_e4

    :cond_e3
    move-object v3, v6

    .line 214
    :cond_e4
    goto :goto_bc

    .line 215
    :cond_e5
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 216
    iget-object v6, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v7

    const/4 v10, 0x1

    if-le v7, v10, :cond_112

    .line 217
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Pagar todos \u00b7 "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, " empr\u00e9stimos"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_114

    .line 218
    :cond_112
    const-string v7, "Comprovante pendente"

    .line 216
    :goto_114
    invoke-virtual {v6, v0, v7}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 219
    iget-object v6, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Total: "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v4, v5}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, "\nEnviado "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v3}, Lbr/com/guerravpn/crediflow/AdminExtra;->waitText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, " \u00b7 "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 220
    invoke-static {v3}, Lbr/com/guerravpn/crediflow/AdminExtra;->dateTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 219
    invoke-virtual {v6, v0, v3}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 221
    nop

    .line 222
    nop

    .line 223
    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v6

    if-le v6, v10, :cond_15c

    const-string v6, "Confirmar todos"

    goto :goto_15e

    :cond_15c
    const-string v6, "Confirmar"

    :goto_15e
    new-instance v7, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0, p3, v4, v5}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda0;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/util/List;D)V

    invoke-virtual {v3, v6, v7}, Lbr/com/guerravpn/crediflow/Ui;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 225
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 226
    goto/16 :goto_a7

    .line 227
    :cond_16f
    return-void
.end method

.method private showClientDetail(Lorg/json/JSONObject;)V
    .registers 11

    .line 378
    const-string v0, "full_name"

    const-string v1, "Cliente"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 379
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 380
    const-string v2, "phone"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "email"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 379
    const-string v2, "CLIENTE"

    invoke-direct {p0, v2, v0, v1}, Lbr/com/guerravpn/crediflow/AdminExtra;->page(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 381
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v1}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 382
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v3, "Resumo"

    invoke-virtual {v2, v1, v3}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 383
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Limite: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "approved_limit"

    const-wide/16 v5, 0x0

    invoke-virtual {p1, v4, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    invoke-static {v7, v8}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nEm aberto: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 384
    const-string v4, "_open"

    invoke-virtual {p1, v4, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    invoke-static {v4, v5}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nSitua\u00e7\u00e3o: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 385
    const-string v4, "_late"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_80

    const-string v4, "Atrasado"

    goto :goto_8a

    .line 386
    :cond_80
    const-string v4, "status"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lbr/com/guerravpn/crediflow/AdminExtra;->statusPt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_8a
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 383
    invoke-virtual {v2, v1, v3}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 387
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 388
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Carregando hist\u00f3rico..."

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 389
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 390
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 391
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 392
    const-string v0, "user_id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 393
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda21;

    invoke-direct {v2, p0, p1, v1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda21;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 426
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 427
    return-void
.end method

.method private showClients()V
    .registers 15

    .line 284
    const-string v0, "Clientes"

    const-string v1, "Busque por nome, telefone ou e-mail e filtre por situa\u00e7\u00e3o."

    const-string v2, "CLIENTES"

    invoke-direct {p0, v2, v0, v1}, Lbr/com/guerravpn/crediflow/AdminExtra;->page(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 286
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Buscar por nome ou telefone"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lbr/com/guerravpn/crediflow/Ui;->input(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v1

    .line 287
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 288
    const-string v2, "todos"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    .line 289
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v11, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 290
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 291
    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 292
    iget-object v4, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v5, "Carregando clientes..."

    invoke-virtual {v4, v0, v5}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v12

    .line 293
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v6, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 294
    const/4 v4, 0x1

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 295
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 296
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    filled-new-array {v0}, [Lorg/json/JSONArray;

    move-result-object v0

    .line 297
    new-instance v13, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda2;

    move-object v4, v13

    move-object v5, p0

    move-object v7, v12

    move-object v8, v0

    move-object v9, v1

    move-object v10, v2

    invoke-direct/range {v4 .. v10}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda2;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/widget/LinearLayout;Landroid/widget/TextView;[Lorg/json/JSONArray;Landroid/widget/EditText;[Ljava/lang/String;)V

    .line 299
    const-string v4, "Pendentes"

    const-string v5, "Atrasados"

    const-string v6, "Todos"

    const-string v7, "Ativos"

    filled-new-array {v6, v7, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    :goto_5f
    const/4 v5, 0x4

    if-ge v3, v5, :cond_75

    aget-object v5, v4, v3

    .line 300
    iget-object v6, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v7, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda3;

    invoke-direct {v7, v2, v5, v13}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda3;-><init>([Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v6, v5, v7}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    .line 304
    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 299
    add-int/lit8 v3, v3, 0x1

    goto :goto_5f

    .line 306
    :cond_75
    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$1;

    invoke-direct {v2, p0, v13}, Lbr/com/guerravpn/crediflow/AdminExtra$1;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 311
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0, v13, v12}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda4;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;[Lorg/json/JSONArray;Ljava/lang/Runnable;Landroid/widget/TextView;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 340
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 341
    return-void
.end method

.method private showCrashReports()V
    .registers 5

    .line 432
    const-string v0, "Relat\u00f3rios de erro do app"

    const-string v1, "Erros capturados no aparelho dos clientes, mais recentes primeiro."

    const-string v2, "DIAGN\u00d3STICO"

    invoke-direct {p0, v2, v0, v1}, Lbr/com/guerravpn/crediflow/AdminExtra;->page(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 434
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Carregando relat\u00f3rios..."

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 435
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 436
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 437
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 438
    new-instance v0, Ljava/lang/Thread;

    new-instance v3, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, v1, v2}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda5;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    invoke-direct {v0, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 465
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 466
    return-void
.end method

.method private showPendingProofs()V
    .registers 5

    .line 163
    const-string v0, "Comprovantes pendentes"

    const-string v1, "S\u00f3 pendentes, agrupados por comprovante. Confirme somente depois de conferir o Pix."

    const-string v2, "CONFER\u00caNCIA"

    invoke-direct {p0, v2, v0, v1}, Lbr/com/guerravpn/crediflow/AdminExtra;->page(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 165
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Carregando comprovantes..."

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 166
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 167
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 168
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    new-instance v0, Ljava/lang/Thread;

    new-instance v3, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda24;

    invoke-direct {v3, p0, v2, v1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda24;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-direct {v0, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 185
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 186
    return-void
.end method

.method private static startOfToday()J
    .registers 3

    .line 564
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 565
    const/16 v1, 0xb

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 566
    const/16 v1, 0xc

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 567
    const/16 v1, 0xd

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 568
    const/16 v1, 0xe

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 569
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method static statusPt(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 584
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 585
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_7a

    :cond_c
    goto :goto_5d

    :sswitch_d
    const-string v0, "approved"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x3

    goto :goto_5e

    :sswitch_17
    const-string v0, "requested"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x6

    goto :goto_5e

    :sswitch_21
    const-string v0, "under_review"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x7

    goto :goto_5e

    :sswitch_2b
    const-string v0, "paid"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x5

    goto :goto_5e

    :sswitch_35
    const-string v0, "late"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_5e

    :sswitch_3f
    const-string v0, "rejected"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x4

    goto :goto_5e

    :sswitch_49
    const-string v0, "pending"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x2

    goto :goto_5e

    :sswitch_53
    const-string v0, "active"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    goto :goto_5e

    :goto_5d
    const/4 v0, -0x1

    :goto_5e
    packed-switch v0, :pswitch_data_9c

    .line 594
    return-object p0

    .line 593
    :pswitch_62
    const-string p0, "Em an\u00e1lise"

    return-object p0

    .line 592
    :pswitch_65
    const-string p0, "Solicitado"

    return-object p0

    .line 591
    :pswitch_68
    const-string p0, "Pago"

    return-object p0

    .line 590
    :pswitch_6b
    const-string p0, "Rejeitado"

    return-object p0

    .line 589
    :pswitch_6e
    const-string p0, "Aprovado"

    return-object p0

    .line 588
    :pswitch_71
    const-string p0, "Pendente"

    return-object p0

    .line 587
    :pswitch_74
    const-string p0, "Atrasado"

    return-object p0

    .line 586
    :pswitch_77
    const-string p0, "Ativo"

    return-object p0

    :sswitch_data_7a
    .sparse-switch
        -0x54d080fa -> :sswitch_53
        -0x28af7669 -> :sswitch_49
        -0x2444eb82 -> :sswitch_3f
        0x3292a6 -> :sswitch_35
        0x3462cc -> :sswitch_2b
        0x162a4e9f -> :sswitch_21
        0x295c976e -> :sswitch_17
        0x46a566b7 -> :sswitch_d
    .end sparse-switch

    :pswitch_data_9c
    .packed-switch 0x0
        :pswitch_77
        :pswitch_74
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
        :pswitch_62
    .end packed-switch
.end method

.method private summaryLocal()Ljava/lang/String;
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 131
    move-object/from16 v12, p0

    const-string v0, "/rest/v1/loans?select=id,total_amount,principal,status,first_due_date,settlement_amount&limit=1000"

    invoke-direct {v12, v0}, Lbr/com/guerravpn/crediflow/AdminExtra;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 133
    nop

    .line 134
    nop

    .line 135
    nop

    .line 136
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 137
    const-wide/32 v3, 0x240c8400

    add-long/2addr v1, v3

    .line 138
    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const/4 v13, 0x0

    :goto_1a
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v13, v14, :cond_76

    .line 139
    invoke-virtual {v0, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 140
    const-string v15, "status"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 141
    const-string v5, "active"

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v3, "late"

    if-nez v5, :cond_3c

    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3c

    move v5, v13

    goto :goto_71

    .line 142
    :cond_3c
    const-string v4, "total_amount"

    move v5, v13

    const-wide/16 v12, 0x0

    invoke-virtual {v14, v4, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v18

    .line 143
    add-double v6, v6, v18

    .line 144
    const-string v4, "first_due_date"

    invoke-virtual {v14, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lbr/com/guerravpn/crediflow/AdminExtra;->parseDate(Ljava/lang/String;)J

    move-result-wide v12

    .line 145
    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6f

    const-wide/16 v3, 0x0

    cmp-long v3, v12, v3

    if-lez v3, :cond_66

    invoke-static {}, Lbr/com/guerravpn/crediflow/AdminExtra;->startOfToday()J

    move-result-wide v14

    cmp-long v4, v12, v14

    if-gez v4, :cond_66

    goto :goto_6f

    .line 147
    :cond_66
    if-lez v3, :cond_71

    cmp-long v3, v12, v1

    if-gtz v3, :cond_71

    .line 148
    add-double v8, v8, v18

    goto :goto_71

    .line 146
    :cond_6f
    :goto_6f
    add-double v10, v10, v18

    .line 138
    :cond_71
    :goto_71
    add-int/lit8 v13, v5, 0x1

    move-object/from16 v12, p0

    goto :goto_1a

    .line 151
    :cond_76
    const-string v0, "/rest/v1/early_payment_requests?select=payoff_amount,status&status=eq.pending&limit=500"

    move-object/from16 v12, p0

    invoke-direct {v12, v0}, Lbr/com/guerravpn/crediflow/AdminExtra;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 153
    nop

    .line 154
    const/4 v5, 0x0

    const-wide/16 v13, 0x0

    :goto_82
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v5, v1, :cond_98

    .line 155
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "payoff_amount"

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    add-double/2addr v13, v1

    .line 154
    add-int/lit8 v5, v5, 0x1

    goto :goto_82

    .line 157
    :cond_98
    const-wide/high16 v15, -0x4010000000000000L    # -1.0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v17

    move-object/from16 v0, p0

    move-wide v1, v6

    move-wide v3, v8

    move-wide v5, v10

    move-wide v7, v15

    move/from16 v9, v17

    move-wide v10, v13

    invoke-direct/range {v0 .. v11}, Lbr/com/guerravpn/crediflow/AdminExtra;->summaryText(DDDDID)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private summaryText(DDDDID)Ljava/lang/String;
    .registers 19

    .line 118
    move/from16 v0, p9

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 119
    const-wide/16 v2, 0x0

    cmpl-double v4, p1, v2

    const-string v5, "\n"

    if-ltz v4, :cond_20

    const-string v4, "A receber: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {p1, p2}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    :cond_20
    cmpl-double v4, p3, v2

    if-ltz v4, :cond_35

    const-string v4, "Vencendo em 7 dias: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {p3, p4}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    :cond_35
    cmpl-double v4, p5, v2

    if-ltz v4, :cond_4a

    const-string v4, "Atrasado: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {p5, p6}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    :cond_4a
    cmpl-double v4, p7, v2

    if-ltz v4, :cond_5f

    const-string v4, "Recebido no m\u00eas: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {p7, p8}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    :cond_5f
    if-ltz v0, :cond_7b

    .line 124
    const-string v4, "Comprovantes pendentes: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 125
    cmpl-double v0, p10, v2

    if-ltz v0, :cond_7b

    const-string v0, " \u00b7 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {p10 .. p11}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    :cond_7b
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static waitText(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 573
    invoke-static {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->parseDate(Ljava/lang/String;)J

    move-result-wide v0

    .line 574
    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    const-string v4, "agora"

    if-gtz p0, :cond_d

    return-object v4

    .line 575
    :cond_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v0

    const-wide/32 v0, 0xea60

    div-long/2addr v5, v0

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 576
    const-wide/16 v2, 0x1

    cmp-long p0, v0, v2

    if-gez p0, :cond_21

    return-object v4

    .line 577
    :cond_21
    const-wide/16 v2, 0x3c

    cmp-long p0, v0, v2

    const-string v4, "h\u00e1 "

    if-gez p0, :cond_41

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " min"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 578
    :cond_41
    div-long/2addr v0, v2

    .line 579
    const-wide/16 v2, 0x18

    cmp-long p0, v0, v2

    if-gez p0, :cond_60

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " h"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 580
    :cond_60
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    div-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " dia(s)"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method synthetic lambda$confirmGroup$10$br-com-guerravpn-crediflow-AdminExtra(Ljava/lang/String;I)V
    .registers 5

    .line 271
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    if-nez p1, :cond_18

    .line 272
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " pagamento(s) confirmado(s)."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2f

    .line 273
    :cond_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " confirmado(s); falhou: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2f
    nop

    .line 271
    const/4 p2, 0x1

    invoke-static {v0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 274
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 275
    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showPendingProofs()V

    .line 276
    return-void
.end method

.method synthetic lambda$confirmGroup$11$br-com-guerravpn-crediflow-AdminExtra(Ljava/util/List;)V
    .registers 9

    .line 239
    const-string v0, ""

    const-string v1, "approved"

    const-string v2, "id"

    .line 240
    nop

    .line 244
    const/4 v3, 0x0

    :try_start_8
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 245
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_11
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_25

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_11

    .line 246
    :cond_25
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 247
    const-string v6, "requestIds"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 248
    const-string v4, "decision"

    invoke-virtual {v5, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 249
    const-string v4, "note"

    invoke-virtual {v5, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 250
    const-string v4, "/functions/v1/admin-review-early-payment"

    iget-object v6, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-object v6, v6, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lbr/com/guerravpn/crediflow/Api;->post(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v4

    .line 252
    if-eqz v4, :cond_50

    invoke-virtual {v4}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v4

    if-eqz v4, :cond_50

    .line 253
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 267
    goto :goto_8e

    .line 255
    :cond_50
    new-instance v4, Ljava/lang/Exception;

    const-string v5, "group endpoint unavailable"

    invoke-direct {v4, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_58} :catch_58

    .line 257
    :catch_58
    move-exception v4

    .line 258
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v4, 0x0

    :goto_5e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    .line 259
    iget-object v6, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-object v6, v6, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    .line 260
    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 259
    invoke-static {v6, v5, v1, v0}, Lbr/com/guerravpn/crediflow/Api;->adminReviewEarlyPayment(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v5

    .line 261
    if-eqz v5, :cond_81

    invoke-virtual {v5}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v6

    if-eqz v6, :cond_81

    .line 262
    add-int/lit8 v4, v4, 0x1

    goto :goto_8c

    .line 263
    :cond_81
    if-nez v3, :cond_8c

    .line 264
    if-eqz v5, :cond_8a

    invoke-virtual {v5}, Lbr/com/guerravpn/crediflow/Api$Resp;->errorMessage()Ljava/lang/String;

    move-result-object v3

    goto :goto_8c

    :cond_8a
    const-string v3, "erro de rede"

    .line 266
    :cond_8c
    :goto_8c
    goto :goto_5e

    .line 258
    :cond_8d
    move p1, v4

    .line 268
    :goto_8e
    nop

    .line 269
    nop

    .line 270
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v1, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, v3, p1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda26;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 277
    return-void
.end method

.method synthetic lambda$confirmGroup$12$br-com-guerravpn-crediflow-AdminExtra(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 238
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda15;

    invoke-direct {p3, p0, p1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda15;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/util/List;)V

    invoke-direct {p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 277
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 238
    return-void
.end method

.method synthetic lambda$exportCsv$23$br-com-guerravpn-crediflow-AdminExtra(Landroid/content/Intent;)V
    .registers 4

    .line 492
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    .line 493
    const-string v1, "Exportar relat\u00f3rio CSV"

    invoke-static {p1, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 492
    invoke-virtual {v0, p1}, Lbr/com/guerravpn/crediflow/MainActivityV06;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$exportCsv$24$br-com-guerravpn-crediflow-AdminExtra()V
    .registers 4

    .line 495
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    const-string v1, "N\u00e3o foi poss\u00edvel gerar o relat\u00f3rio."

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 496
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 495
    return-void
.end method

.method synthetic lambda$exportCsv$25$br-com-guerravpn-crediflow-AdminExtra()V
    .registers 18

    .line 474
    move-object/from16 v1, p0

    const-string v0, "%.2f"

    :try_start_4
    const-string v2, "/rest/v1/loans?select=id,user_id,principal,total_amount,status,requested_at,first_due_date&order=requested_at.desc&limit=1000"

    invoke-direct {v1, v2}, Lbr/com/guerravpn/crediflow/AdminExtra;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 476
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "emprestimo;cliente;principal;total;situacao;solicitado;vencimento\n"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 478
    const/4 v4, 0x0

    move v5, v4

    :goto_13
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_bd

    .line 479
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 480
    const-string v7, "id"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lbr/com/guerravpn/crediflow/AdminExtra;->csvCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0x3b

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "user_id"

    .line 481
    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lbr/com/guerravpn/crediflow/AdminExtra;->csvCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v10, 0x1

    new-array v11, v10, [Ljava/lang/Object;

    const-string v12, "principal"

    .line 482
    const-wide/16 v13, 0x0

    invoke-virtual {v6, v12, v13, v14}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    aput-object v12, v11, v4

    invoke-static {v9, v0, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v10, v10, [Ljava/lang/Object;

    const-string v11, "total_amount"

    .line 483
    invoke-virtual {v6, v11, v13, v14}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    aput-object v11, v10, v4

    invoke-static {v9, v0, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "status"

    .line 484
    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lbr/com/guerravpn/crediflow/AdminExtra;->statusPt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lbr/com/guerravpn/crediflow/AdminExtra;->csvCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "requested_at"

    .line 485
    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lbr/com/guerravpn/crediflow/AdminExtra;->dateTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "first_due_date"

    .line 486
    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lbr/com/guerravpn/crediflow/AdminExtra;->dateOnly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0xa

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 478
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_13

    .line 488
    :cond_bd
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 489
    const-string v2, "text/csv"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 490
    const-string v2, "android.intent.extra.SUBJECT"

    const-string v4, "CrediFlow - relat\u00f3rio de empr\u00e9stimos"

    invoke-virtual {v0, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 491
    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 492
    iget-object v2, v1, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v3, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda16;

    invoke-direct {v3, v1, v0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda16;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/content/Intent;)V

    invoke-virtual {v2, v3}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_e3
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_e3} :catch_e4

    .line 497
    goto :goto_ef

    .line 494
    :catch_e4
    move-exception v0

    .line 495
    iget-object v0, v1, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda17;

    invoke-direct {v2, v1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda17;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    invoke-virtual {v0, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 498
    :goto_ef
    return-void
.end method

.method synthetic lambda$injectInto$0$br-com-guerravpn-crediflow-AdminExtra(Landroid/view/View;)V
    .registers 2

    .line 77
    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showClients()V

    return-void
.end method

.method synthetic lambda$injectInto$1$br-com-guerravpn-crediflow-AdminExtra(Landroid/view/View;)V
    .registers 2

    .line 78
    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showPendingProofs()V

    return-void
.end method

.method synthetic lambda$injectInto$2$br-com-guerravpn-crediflow-AdminExtra(Landroid/view/View;)V
    .registers 2

    .line 79
    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showCrashReports()V

    return-void
.end method

.method synthetic lambda$injectInto$3$br-com-guerravpn-crediflow-AdminExtra(Landroid/view/View;)V
    .registers 2

    .line 80
    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->exportCsv()V

    return-void
.end method

.method synthetic lambda$loadSummary$5$br-com-guerravpn-crediflow-AdminExtra(Landroid/widget/TextView;)V
    .registers 18

    .line 91
    move-object/from16 v13, p0

    :try_start_2
    const-string v0, "/functions/v1/admin-summary"

    iget-object v1, v13, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-object v1, v1, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {v0, v1}, Lbr/com/guerravpn/crediflow/Api;->get(Ljava/lang/String;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v0

    .line 92
    if-eqz v0, :cond_59

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v1

    if-eqz v1, :cond_59

    .line 93
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;

    move-result-object v0

    .line 94
    const-string v1, "pendingProofs"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 95
    const-string v2, "receivableAmount"

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    const-string v2, "dueNext7DaysAmount"

    .line 96
    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    const-string v2, "overdueAmount"

    .line 97
    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    const-string v2, "receivedThisMonthAmount"

    .line 98
    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    .line 99
    const/4 v0, -0x1

    if-eqz v1, :cond_41

    const-string v2, "count"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 100
    :cond_41
    if-eqz v1, :cond_4b

    const-string v2, "amount"

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    move-wide v14, v1

    goto :goto_4c

    :cond_4b
    move-wide v14, v3

    .line 95
    :goto_4c
    move-object/from16 v1, p0

    move-wide v2, v5

    move-wide v4, v7

    move-wide v6, v9

    move-wide v8, v11

    move v10, v0

    move-wide v11, v14

    invoke-direct/range {v1 .. v12}, Lbr/com/guerravpn/crediflow/AdminExtra;->summaryText(DDDDID)Ljava/lang/String;

    move-result-object v0

    .line 101
    goto :goto_5d

    .line 102
    :cond_59
    invoke-direct/range {p0 .. p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->summaryLocal()Ljava/lang/String;

    move-result-object v0
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5d} :catch_5e

    .line 110
    :goto_5d
    goto :goto_67

    .line 104
    :catch_5e
    move-exception v0

    .line 106
    :try_start_5f
    invoke-direct/range {p0 .. p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->summaryLocal()Ljava/lang/String;

    move-result-object v0
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_5f .. :try_end_63} :catch_64

    .line 109
    goto :goto_67

    .line 107
    :catch_64
    move-exception v0

    .line 108
    const-string v0, "N\u00e3o foi poss\u00edvel carregar o resumo agora."

    .line 111
    :goto_67
    nop

    .line 112
    iget-object v1, v13, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda14;

    move-object/from16 v3, p1

    invoke-direct {v2, v3, v0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda14;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 113
    return-void
.end method

.method synthetic lambda$page$26$br-com-guerravpn-crediflow-AdminExtra()V
    .registers 2

    .line 507
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->showHome()V

    .line 508
    return-void
.end method

.method synthetic lambda$renderClients$17$br-com-guerravpn-crediflow-AdminExtra(Lorg/json/JSONObject;Landroid/view/View;)V
    .registers 3

    .line 370
    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/AdminExtra;->showClientDetail(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$renderPending$9$br-com-guerravpn-crediflow-AdminExtra(Ljava/util/List;DLandroid/view/View;)V
    .registers 5

    .line 224
    invoke-direct {p0, p1, p2, p3}, Lbr/com/guerravpn/crediflow/AdminExtra;->confirmGroup(Ljava/util/List;D)V

    return-void
.end method

.method synthetic lambda$showClientDetail$19$br-com-guerravpn-crediflow-AdminExtra(Ljava/lang/String;Landroid/widget/TextView;)V
    .registers 16

    .line 394
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 396
    :try_start_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/rest/v1/loans?select=id,principal,total_amount,status,requested_at,first_due_date&user_id=eq."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&order=requested_at.desc&limit=100"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lbr/com/guerravpn/crediflow/AdminExtra;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 399
    const-string v2, "Empr\u00e9stimos\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 400
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_32

    const-string v2, "Nenhum empr\u00e9stimo.\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 401
    :cond_32
    const/4 v2, 0x0

    move v3, v2

    :goto_34
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_38} :catch_10f

    const-string v5, "\n"

    const-string v6, "status"

    const-wide/16 v7, 0x0

    const-string v9, "\u2022 "

    const-string v10, " \u00b7 "

    if-ge v3, v4, :cond_96

    .line 402
    :try_start_44
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 403
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "requested_at"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lbr/com/guerravpn/crediflow/AdminExtra;->dateTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 404
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "total_amount"

    invoke-virtual {v4, v11, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    invoke-static {v7, v8}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 405
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lbr/com/guerravpn/crediflow/AdminExtra;->statusPt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00b7 vence "

    .line 406
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "first_due_date"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lbr/com/guerravpn/crediflow/AdminExtra;->dateOnly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 407
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 401
    add-int/lit8 v3, v3, 0x1

    goto :goto_34

    .line 409
    :cond_96
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/rest/v1/early_payment_requests?select=payoff_amount,payment_type,status,submitted_at,created_at&user_id=eq."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "&order=created_at.desc&limit=100"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/AdminExtra;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 412
    const-string v1, "\nPagamentos antecipados\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 413
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_c3

    const-string v1, "Nenhum pagamento antecipado.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 414
    :cond_c3
    nop

    :goto_c4
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_10e

    .line 415
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 416
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "submitted_at"

    const-string v11, "created_at"

    .line 417
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 416
    invoke-virtual {v1, v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lbr/com/guerravpn/crediflow/AdminExtra;->dateTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 418
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "payoff_amount"

    invoke-virtual {v1, v4, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    invoke-static {v11, v12}, Lbr/com/guerravpn/crediflow/AdminExtra;->money(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 419
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lbr/com/guerravpn/crediflow/AdminExtra;->statusPt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_10b
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_10b} :catch_10f

    .line 414
    add-int/lit8 v2, v2, 0x1

    goto :goto_c4

    .line 423
    :cond_10e
    goto :goto_115

    .line 421
    :catch_10f
    move-exception p1

    .line 422
    const-string p1, "N\u00e3o foi poss\u00edvel carregar o hist\u00f3rico completo."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 424
    :goto_115
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 425
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v1, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda18;

    invoke-direct {v1, p2, p1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda18;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 426
    return-void
.end method

.method synthetic lambda$showClients$13$br-com-guerravpn-crediflow-AdminExtra(Landroid/widget/LinearLayout;Landroid/widget/TextView;[Lorg/json/JSONArray;Landroid/widget/EditText;[Ljava/lang/String;)V
    .registers 13

    .line 297
    const/4 v0, 0x0

    aget-object v4, p3, v0

    .line 298
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    aget-object v6, p5, v0

    .line 297
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lbr/com/guerravpn/crediflow/AdminExtra;->renderClients(Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showClients$16$br-com-guerravpn-crediflow-AdminExtra([Lorg/json/JSONArray;Ljava/lang/Runnable;Landroid/widget/TextView;)V
    .registers 23

    .line 313
    move-object/from16 v1, p0

    :try_start_2
    const-string v0, "/rest/v1/credit_applications?select=id,user_id,status,email,full_name,phone,approved_limit,created_at&order=created_at.desc&limit=500"

    invoke-direct {v1, v0}, Lbr/com/guerravpn/crediflow/AdminExtra;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 316
    const-string v2, "/rest/v1/loans?select=id,user_id,total_amount,status,first_due_date&limit=1000"

    invoke-direct {v1, v2}, Lbr/com/guerravpn/crediflow/AdminExtra;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 318
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 319
    const/4 v4, 0x0

    move v5, v4

    :goto_15
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_19} :catch_ab

    const-wide/16 v9, 0x0

    const-string v11, "user_id"

    const/4 v12, 0x1

    if-ge v5, v6, :cond_6a

    .line 320
    :try_start_20
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 321
    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 322
    invoke-interface {v3, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_35

    invoke-interface {v3, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [D

    goto :goto_38

    :cond_35
    const/4 v13, 0x2

    new-array v13, v13, [D

    .line 323
    :goto_38
    const-string v14, "status"

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 324
    const-string v15, "active"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_44} :catch_ab

    const-string v7, "late"

    if-nez v15, :cond_4e

    :try_start_48
    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5a

    :cond_4e
    aget-wide v17, v13, v4

    const-string v8, "total_amount"

    invoke-virtual {v6, v8, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    add-double v17, v17, v8

    aput-wide v17, v13, v4

    .line 325
    :cond_5a
    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_64

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    aput-wide v6, v13, v12

    .line 326
    :cond_64
    invoke-interface {v3, v11, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    .line 328
    :cond_6a
    move v2, v4

    :goto_6b
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v2, v5, :cond_a1

    .line 329
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 330
    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [D

    .line 331
    const-string v7, "_open"

    if-nez v6, :cond_85

    move-wide v13, v9

    goto :goto_87

    :cond_85
    aget-wide v13, v6, v4

    :goto_87
    invoke-virtual {v5, v7, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 332
    const-string v7, "_late"

    if-eqz v6, :cond_98

    aget-wide v13, v6, v12

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    cmpl-double v6, v13, v15

    if-nez v6, :cond_9a

    move v6, v12

    goto :goto_9b

    :cond_98
    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    :cond_9a
    move v6, v4

    :goto_9b
    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 328
    add-int/lit8 v2, v2, 0x1

    goto :goto_6b

    .line 334
    :cond_a1
    aput-object v0, p1, v4

    .line 335
    iget-object v0, v1, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    move-object/from16 v2, p2

    invoke-virtual {v0, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_aa} :catch_ab

    .line 339
    goto :goto_b8

    .line 336
    :catch_ab
    move-exception v0

    .line 337
    iget-object v0, v1, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda23;

    move-object/from16 v3, p3

    invoke-direct {v2, v3}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda23;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 340
    :goto_b8
    return-void
.end method

.method synthetic lambda$showCrashReports$20$br-com-guerravpn-crediflow-AdminExtra(Lorg/json/JSONArray;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    .registers 10

    .line 444
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_c

    .line 445
    const-string p1, "Nenhum erro registrado. Bom sinal."

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 446
    return-void

    .line 448
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " relat\u00f3rio(s)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 449
    const/4 p2, 0x0

    :goto_27
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p2, v0, :cond_a9

    .line 450
    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 451
    if-nez v0, :cond_34

    goto :goto_a5

    .line 452
    :cond_34
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v1}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 453
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Vers\u00e3o "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "app_version"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u00b7 build "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 454
    const-string v4, "build_code"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 453
    invoke-virtual {v2, v1, v3}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 455
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "created_at"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lbr/com/guerravpn/crediflow/AdminExtra;->dateTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 456
    const-string v5, "exception_type"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 457
    const-string v4, "exception_message"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 455
    invoke-virtual {v2, v1, v0}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 458
    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 449
    :goto_a5
    add-int/lit8 p2, p2, 0x1

    goto/16 :goto_27

    .line 460
    :cond_a9
    return-void
.end method

.method synthetic lambda$showCrashReports$22$br-com-guerravpn-crediflow-AdminExtra(Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    .registers 6

    .line 440
    :try_start_0
    const-string v0, "/rest/v1/app_crash_reports?select=app_version,build_code,exception_type,exception_message,created_at&order=created_at.desc&limit=100"

    invoke-direct {p0, v0}, Lbr/com/guerravpn/crediflow/AdminExtra;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 443
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda19;

    invoke-direct {v2, p0, v0, p1, p2}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda19;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Lorg/json/JSONArray;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    invoke-virtual {v1, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11

    .line 464
    goto :goto_1c

    .line 461
    :catch_11
    move-exception p2

    .line 462
    iget-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda20;

    invoke-direct {v0, p1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda20;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p2, v0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 465
    :goto_1c
    return-void
.end method

.method synthetic lambda$showPendingProofs$6$br-com-guerravpn-crediflow-AdminExtra(Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;)V
    .registers 4

    .line 180
    invoke-direct {p0, p1, p2, p3}, Lbr/com/guerravpn/crediflow/AdminExtra;->renderPending(Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;)V

    return-void
.end method

.method synthetic lambda$showPendingProofs$8$br-com-guerravpn-crediflow-AdminExtra(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 6

    .line 171
    :try_start_0
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-object v0, v0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {v0}, Lbr/com/guerravpn/crediflow/Api;->adminEarlyPayments(Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v0

    .line 172
    if-eqz v0, :cond_21

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_21

    .line 173
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "items"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    .line 174
    :goto_22
    if-nez v0, :cond_2a

    .line 175
    const-string v0, "/rest/v1/early_payment_requests?select=id,loan_id,user_id,payoff_amount,payment_type,status,proof_path,submitted_at,created_at&status=eq.pending&order=created_at.asc&limit=500"

    invoke-direct {p0, v0}, Lbr/com/guerravpn/crediflow/AdminExtra;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 179
    :cond_2a
    nop

    .line 180
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, p1, p2, v0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda6;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;)V

    invoke-virtual {v1, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_35} :catch_36

    .line 184
    goto :goto_41

    .line 181
    :catch_36
    move-exception p1

    .line 182
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda7;

    invoke-direct {v0, p2}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda7;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 185
    :goto_41
    return-void
.end method
