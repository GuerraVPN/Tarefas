.class public Lbr/com/guerravpn/crediflow/AdminCapital;
.super Ljava/lang/Object;
.source "AdminCapital.java"


# static fields
.field static final PT:Ljava/util/Locale;

.field private static final RED_STRONG:I


# instance fields
.field private final act:Lbr/com/guerravpn/crediflow/MainActivityV06;

.field private final host:Lbr/com/guerravpn/crediflow/AdminExtra;

.field private final ui:Lbr/com/guerravpn/crediflow/Ui;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0xff

    const/16 v1, 0x46

    .line 37
    invoke-static {v0, v1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lbr/com/guerravpn/crediflow/AdminCapital;->RED_STRONG:I

    .line 38
    new-instance v0, Ljava/util/Locale;

    const-string v1, "pt"

    const-string v2, "BR"

    invoke-direct {v0, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lbr/com/guerravpn/crediflow/AdminCapital;->PT:Ljava/util/Locale;

    return-void
.end method

.method constructor <init>(Lbr/com/guerravpn/crediflow/MainActivityV06;Lbr/com/guerravpn/crediflow/Ui;Lbr/com/guerravpn/crediflow/AdminExtra;)V
    .registers 4

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    .line 46
    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    .line 47
    iput-object p3, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->host:Lbr/com/guerravpn/crediflow/AdminExtra;

    return-void
.end method

.method private capitalText(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 6

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "capitalTotal"

    .line 88
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    goto :goto_3a

    :cond_14
    const-string v2, "Capital total: "

    .line 92
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v2, 0x0

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    invoke-static {v1, v2}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nDispon\u00edvel para novos limites: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "availableForLimits"

    .line 94
    invoke-static {p1, v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->moneyOrDash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3f

    :cond_3a
    :goto_3a
    const-string v1, "Capital total ainda n\u00e3o definido. Defina abaixo quanto voc\u00ea tem para emprestar e o app avisa quando os limites passarem disso.\n"

    .line 89
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3f
    const-string v1, "Comprometido em limites: "

    .line 96
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "committedLimits"

    invoke-static {p1, v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->moneyOrDash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "activeLimitCount"

    .line 97
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6d

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6d

    const-string v2, " ("

    .line 98
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " cliente(s))"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6d
    const-string v1, "\nPrincipal em aberto: "

    .line 100
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "openPrincipal"

    invoke-static {p1, v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->moneyOrDash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static csvCell(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 532
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "\"\""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static dateOnly(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 481
    invoke-static {p0}, Lbr/com/guerravpn/crediflow/AdminCapital;->parseDate(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_f

    if-nez p0, :cond_e

    const-string p0, ""

    :cond_e
    return-object p0

    .line 483
    :cond_f
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v2, "dd/MM/yyyy"

    sget-object v3, Lbr/com/guerravpn/crediflow/AdminCapital;->PT:Ljava/util/Locale;

    invoke-direct {p0, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 484
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 485
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static dateTime(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 473
    invoke-static {p0}, Lbr/com/guerravpn/crediflow/AdminCapital;->parseDate(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_f

    if-nez p0, :cond_e

    const-string p0, ""

    :cond_e
    return-object p0

    .line 475
    :cond_f
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v2, "dd/MM/yyyy HH:mm"

    sget-object v3, Lbr/com/guerravpn/crediflow/AdminCapital;->PT:Ljava/util/Locale;

    invoke-direct {p0, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 476
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 477
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static dueText(DIDI)Ljava/lang/String;
    .registers 9

    .line 537
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " empr\u00e9stimo(s) \u00b7 "

    if-lez p2, :cond_21

    const-string v2, "\u26a0 Vencendo hoje: "

    .line 539
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 540
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " a receber hoje"

    .line 541
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_26

    :cond_21
    const-string p0, "Vencendo hoje: nenhum"

    .line 543
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_26
    const-string p0, "\n"

    .line 545
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez p5, :cond_40

    const-string p0, "Vencendo amanh\u00e3: "

    .line 547
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 548
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3, p4}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_45

    :cond_40
    const-string p0, "Vencendo amanh\u00e3: nenhum"

    .line 550
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 552
    :goto_45
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$loadCapital$2(Landroid/widget/TextView;Ljava/lang/String;ZLandroid/widget/EditText;D)V
    .registers 6

    .line 73
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_1e

    .line 74
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1e

    .line 75
    invoke-static {p4, p5}, Lbr/com/guerravpn/crediflow/AdminCapital;->plainMoney(D)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_1e
    return-void
.end method

.method static synthetic lambda$loadCapital$3(Landroid/widget/TextView;)V
    .registers 2

    const-string v0, "N\u00e3o foi poss\u00edvel carregar o capital agora. Verifique a internet e tente de novo."

    .line 79
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showClientDetail$11(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 2

    .line 320
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showCrashReports$19(Landroid/widget/TextView;)V
    .registers 2

    const-string v0, "N\u00e3o foi poss\u00edvel carregar os relat\u00f3rios de erro."

    .line 419
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private loadCapital(Landroid/widget/TextView;Landroid/widget/EditText;)V
    .registers 5

    .line 66
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda1;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Landroid/widget/TextView;Landroid/widget/EditText;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 83
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static money(D)Ljava/lang/String;
    .registers 3

    .line 469
    sget-object v0, Lbr/com/guerravpn/crediflow/AdminCapital;->PT:Ljava/util/Locale;

    invoke-static {v0}, Ljava/text/NumberFormat;->getCurrencyInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static moneyOrDash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 160
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_17

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide p0

    invoke-static {p0, p1}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object p0

    goto :goto_19

    :cond_17
    const-string p0, "\u2014"

    :goto_19
    return-object p0
.end method

.method static parseDate(Ljava/lang/String;)J
    .registers 9

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_51

    .line 489
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_51

    :cond_b
    const/4 v2, 0x5

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "yyyy-MM-dd\'T\'HH:mm:ss.SSSXXX"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "yyyy-MM-dd\'T\'HH:mm:ssXXX"

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const/4 v4, 0x2

    const-string v6, "yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'"

    aput-object v6, v3, v4

    const/4 v4, 0x3

    const-string v6, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    aput-object v6, v3, v4

    const/4 v4, 0x4

    const-string v6, "yyyy-MM-dd"

    aput-object v6, v3, v4

    :goto_27
    if-ge v5, v2, :cond_51

    .line 492
    aget-object v4, v3, v5

    .line 494
    :try_start_2b
    new-instance v6, Ljava/text/SimpleDateFormat;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v6, v4, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v7, "\'Z\'"

    .line 495
    invoke-virtual {v4, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_43

    const-string v4, "UTC"

    invoke-static {v4}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 496
    :cond_43
    invoke-virtual {v6, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v4

    if-eqz v4, :cond_4e

    .line 497
    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_4d} :catch_4e

    return-wide v0

    :catch_4e
    :cond_4e
    add-int/lit8 v5, v5, 0x1

    goto :goto_27

    :cond_51
    :goto_51
    return-wide v0
.end method

.method static parseMoneyInput(Ljava/lang/String;)D
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "vazio"

    if-eqz p0, :cond_60

    .line 166
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "R$"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 167
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5a

    const-string v0, ","

    .line 168
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v3, "."

    if-eqz v1, :cond_2f

    .line 169
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_3b

    :cond_2f
    const-string v0, "[0-9]{1,3}(\\.[0-9]{3})+"

    .line 170
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 171
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 173
    :cond_3b
    :goto_3b
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpg-double p0, v0, v2

    if-ltz p0, :cond_52

    .line 174
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result p0

    if-nez p0, :cond_52

    invoke-static {v0, v1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result p0

    if-nez p0, :cond_52

    return-wide v0

    .line 175
    :cond_52
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "valor inv\u00e1lido"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 167
    :cond_5a
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 165
    :cond_60
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static plainMoney(D)Ljava/lang/String;
    .registers 5

    .line 181
    sget-object v0, Lbr/com/guerravpn/crediflow/AdminCapital;->PT:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    aput-object p0, v1, v2

    const-string p0, "%.2f"

    invoke-static {v0, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private rpcObject(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-object v0, v0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lbr/com/guerravpn/crediflow/Api;->post(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object p1

    if-eqz p1, :cond_35

    .line 143
    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result p2

    if-nez p2, :cond_11

    goto :goto_35

    .line 148
    :cond_11
    :try_start_11
    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;

    move-result-object p2
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_15} :catch_16

    goto :goto_17

    :catch_16
    const/4 p2, 0x0

    :goto_17
    if-nez p2, :cond_2a

    .line 152
    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_2a

    .line 153
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_2a

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    :cond_2a
    if-eqz p2, :cond_2d

    return-object p2

    .line 155
    :cond_2d
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "resposta vazia"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 144
    :cond_35
    :goto_35
    new-instance p2, Ljava/lang/Exception;

    if-eqz p1, :cond_3e

    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->errorMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_40

    :cond_3e
    const-string p1, "sem resposta"

    :goto_40
    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private saveCapital(Landroid/widget/EditText;Landroid/widget/TextView;Z)V
    .registers 12

    if-eqz p3, :cond_5

    const/4 v0, 0x0

    :goto_3
    move-object v3, v0

    goto :goto_16

    .line 110
    :cond_5
    :try_start_5
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->parseMoneyInput(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_15} :catch_2e

    goto :goto_3

    :goto_16
    const-string v0, "Salvando capital..."

    .line 117
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    new-instance v0, Ljava/lang/Thread;

    new-instance v7, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda12;

    move-object v1, v7

    move-object v2, p0

    move-object v4, p2

    move v5, p3

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda12;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Ljava/lang/Double;Landroid/widget/TextView;ZLandroid/widget/EditText;)V

    invoke-direct {v0, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 138
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    .line 112
    :catch_2e
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    const-string p2, "Digite o capital total, ex.: 5.000,00. Para apagar, use Limpar capital."

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 113
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private saveClientLimit(Lorg/json/JSONObject;Landroid/widget/EditText;Z)V
    .registers 13

    .line 328
    :try_start_0
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->parseMoneyInput(Ljava/lang/String;)D

    move-result-wide v4
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_2b

    .line 334
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    const-string v1, "Salvando limite..."

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 335
    new-instance v0, Ljava/lang/Thread;

    new-instance v8, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda20;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p1

    move v6, p3

    move-object v7, p2

    invoke-direct/range {v1 .. v7}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda20;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Lorg/json/JSONObject;DZLandroid/widget/EditText;)V

    invoke-direct {v0, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 383
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    .line 330
    :catch_2b
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    const-string p2, "Digite o novo limite, ex.: 500,00."

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 331
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static startOfToday()J
    .registers 3

    .line 556
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    const/4 v2, 0x0

    .line 557
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xc

    .line 558
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    .line 559
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xe

    .line 560
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 561
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method static statusPt(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 517
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_86

    goto/16 :goto_69

    :sswitch_12
    const-string v0, "approved"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_69

    :cond_1b
    const/4 v1, 0x7

    goto :goto_69

    :sswitch_1d
    const-string v0, "requested"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    goto :goto_69

    :cond_26
    const/4 v1, 0x6

    goto :goto_69

    :sswitch_28
    const-string v0, "under_review"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    goto :goto_69

    :cond_31
    const/4 v1, 0x5

    goto :goto_69

    :sswitch_33
    const-string v0, "paid"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3c

    goto :goto_69

    :cond_3c
    const/4 v1, 0x4

    goto :goto_69

    :sswitch_3e
    const-string v0, "late"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    goto :goto_69

    :cond_47
    const/4 v1, 0x3

    goto :goto_69

    :sswitch_49
    const-string v0, "rejected"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    goto :goto_69

    :cond_52
    const/4 v1, 0x2

    goto :goto_69

    :sswitch_54
    const-string v0, "pending"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5d

    goto :goto_69

    :cond_5d
    const/4 v1, 0x1

    goto :goto_69

    :sswitch_5f
    const-string v0, "active"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_68

    goto :goto_69

    :cond_68
    const/4 v1, 0x0

    :goto_69
    packed-switch v1, :pswitch_data_a8

    return-object p0

    :pswitch_6d
    const-string p0, "Aprovado"

    return-object p0

    :pswitch_70
    const-string p0, "Solicitado"

    return-object p0

    :pswitch_73
    const-string p0, "Em an\u00e1lise"

    return-object p0

    :pswitch_76
    const-string p0, "Pago"

    return-object p0

    :pswitch_79
    const-string p0, "Atrasado"

    return-object p0

    :pswitch_7c
    const-string p0, "Rejeitado"

    return-object p0

    :pswitch_7f
    const-string p0, "Pendente"

    return-object p0

    :pswitch_82
    const-string p0, "Ativo"

    return-object p0

    nop

    :sswitch_data_86
    .sparse-switch
        -0x54d080fa -> :sswitch_5f
        -0x28af7669 -> :sswitch_54
        -0x2444eb82 -> :sswitch_49
        0x3292a6 -> :sswitch_3e
        0x3462cc -> :sswitch_33
        0x162a4e9f -> :sswitch_28
        0x295c976e -> :sswitch_1d
        0x46a566b7 -> :sswitch_12
    .end sparse-switch

    :pswitch_data_a8
    .packed-switch 0x0
        :pswitch_82
        :pswitch_7f
        :pswitch_7c
        :pswitch_79
        :pswitch_76
        :pswitch_73
        :pswitch_70
        :pswitch_6d
    .end packed-switch
.end method

.method private updateExcess(Landroid/widget/TextView;DD)V
    .registers 9

    const-wide v0, 0x3f747ae147ae147bL    # 0.005

    add-double/2addr v0, p2

    cmpl-double v2, p4, v0

    if-lez v2, :cond_43

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Limite "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2, p3}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 pegou "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-double p2, p4, p2

    .line 200
    invoke-static {p2, p3}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " a mais (comprometido "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    invoke-static {p4, p5}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 199
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x0

    .line 202
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_4d

    :cond_43
    const-string p2, ""

    .line 204
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p2, 0x8

    .line 205
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_4d
    return-void
.end method

.method static waitText(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 505
    invoke-static {p0}, Lbr/com/guerravpn/crediflow/AdminCapital;->parseDate(Ljava/lang/String;)J

    move-result-wide v0

    const-string p0, "agora"

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_d

    return-object p0

    .line 507
    :cond_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    const-wide/32 v0, 0xea60

    div-long/2addr v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x1

    cmp-long v4, v0, v2

    if-gez v4, :cond_21

    return-object p0

    :cond_21
    const-wide/16 v2, 0x3c

    const-string p0, "h\u00e1 "

    cmp-long v4, v0, v2

    if-gez v4, :cond_3b

    .line 509
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " min"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 510
    :cond_3b
    div-long/2addr v0, v2

    const-wide/16 v2, 0x18

    cmp-long v4, v0, v2

    if-gez v4, :cond_54

    .line 511
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " h"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 512
    :cond_54
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    div-long/2addr v0, v2

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " dia(s)"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static whatsAppNumber(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    const-string v1, "[^0-9]"

    .line 211
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 212
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa

    if-eq v1, v2, :cond_1b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xb

    if-ne v1, v2, :cond_29

    :cond_1b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "55"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 213
    :cond_29
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xc

    if-lt v1, v2, :cond_32

    move-object v0, p0

    :cond_32
    return-object v0
.end method


# virtual methods
.method addCapitalCard(Landroid/widget/LinearLayout;)V
    .registers 8

    .line 53
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 54
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Capital total"

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 55
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Carregando capital..."

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 56
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v3, "Capital total para emprestar (R$)"

    const/16 v4, 0x2002

    invoke-virtual {v2, v3, v4}, Lbr/com/guerravpn/crediflow/Ui;->input(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v2

    .line 58
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 59
    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v4, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0, v2, v1}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda6;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Landroid/widget/EditText;Landroid/widget/TextView;)V

    const-string v5, "Salvar capital"

    invoke-virtual {v3, v5, v4}, Lbr/com/guerravpn/crediflow/Ui;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 60
    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v4, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda7;

    invoke-direct {v4, p0, v2, v1}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda7;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Landroid/widget/EditText;Landroid/widget/TextView;)V

    const-string v5, "Limpar capital"

    invoke-virtual {v3, v5, v4}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 61
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 62
    invoke-direct {p0, v1, v2}, Lbr/com/guerravpn/crediflow/AdminCapital;->loadCapital(Landroid/widget/TextView;Landroid/widget/EditText;)V

    return-void
.end method

.method excessView(Landroid/widget/LinearLayout;DD)Landroid/widget/TextView;
    .registers 13

    .line 186
    new-instance v6, Landroid/widget/TextView;

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 187
    sget v0, Lbr/com/guerravpn/crediflow/AdminCapital;->RED_STRONG:I

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v0, 0x41800000    # 16.0f

    .line 188
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 189
    invoke-virtual {v6, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 190
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x0

    .line 191
    invoke-virtual {v6, v1, v0, v1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object v0, p0

    move-object v1, v6

    move-wide v2, p2

    move-wide v4, p4

    .line 192
    invoke-direct/range {v0 .. v5}, Lbr/com/guerravpn/crediflow/AdminCapital;->updateExcess(Landroid/widget/TextView;DD)V

    .line 193
    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v6
.end method

.method exportCsv()V
    .registers 4

    .line 428
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    const-string v1, "Gerando relat\u00f3rio..."

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 429
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda0;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 455
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method getArray(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 461
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-object v0, v0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {p1, v0}, Lbr/com/guerravpn/crediflow/Api;->get(Ljava/lang/String;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object p1

    if-eqz p1, :cond_1c

    .line 462
    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_17

    goto :goto_1c

    .line 465
    :cond_17
    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object p1

    return-object p1

    .line 463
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

.method synthetic lambda$addCapitalCard$0$br-com-guerravpn-crediflow-AdminCapital(Landroid/widget/EditText;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 4

    .line 0
    const/4 p3, 0x0

    .line 59
    invoke-direct {p0, p1, p2, p3}, Lbr/com/guerravpn/crediflow/AdminCapital;->saveCapital(Landroid/widget/EditText;Landroid/widget/TextView;Z)V

    return-void
.end method

.method synthetic lambda$addCapitalCard$1$br-com-guerravpn-crediflow-AdminCapital(Landroid/widget/EditText;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 4

    .line 0
    const/4 p3, 0x1

    .line 60
    invoke-direct {p0, p1, p2, p3}, Lbr/com/guerravpn/crediflow/AdminCapital;->saveCapital(Landroid/widget/EditText;Landroid/widget/TextView;Z)V

    return-void
.end method

.method synthetic lambda$exportCsv$21$br-com-guerravpn-crediflow-AdminCapital(Landroid/content/Intent;)V
    .registers 4

    .line 449
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    const-string v1, "Exportar relat\u00f3rio CSV"

    .line 450
    invoke-static {p1, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 449
    invoke-virtual {v0, p1}, Lbr/com/guerravpn/crediflow/MainActivityV06;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$exportCsv$22$br-com-guerravpn-crediflow-AdminCapital()V
    .registers 4

    .line 452
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    const-string v1, "N\u00e3o foi poss\u00edvel gerar o relat\u00f3rio."

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 453
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$exportCsv$23$br-com-guerravpn-crediflow-AdminCapital()V
    .registers 16

    .line 0
    const-string v0, "%.2f"

    :try_start_2
    const-string v1, "/rest/v1/loans?select=id,user_id,principal,total_amount,status,requested_at,first_due_date&order=requested_at.desc&limit=1000"

    .line 431
    invoke-virtual {p0, v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 433
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "emprestimo;cliente;principal;total;situacao;solicitado;vencimento\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 435
    :goto_11
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_ae

    .line 436
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "id"

    .line 437
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lbr/com/guerravpn/crediflow/AdminCapital;->csvCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x3b

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v7, "user_id"

    .line 438
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lbr/com/guerravpn/crediflow/AdminCapital;->csvCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v8, 0x1

    new-array v9, v8, [Ljava/lang/Object;

    const-string v10, "principal"

    const-wide/16 v11, 0x0

    .line 439
    invoke-virtual {v5, v10, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    aput-object v10, v9, v3

    invoke-static {v7, v0, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v8, v8, [Ljava/lang/Object;

    const-string v9, "total_amount"

    .line 440
    invoke-virtual {v5, v9, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    aput-object v9, v8, v3

    invoke-static {v7, v0, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v7, "status"

    .line 441
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lbr/com/guerravpn/crediflow/AdminCapital;->statusPt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lbr/com/guerravpn/crediflow/AdminCapital;->csvCell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v7, "requested_at"

    .line 442
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lbr/com/guerravpn/crediflow/AdminCapital;->dateTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v6, "first_due_date"

    .line 443
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lbr/com/guerravpn/crediflow/AdminCapital;->dateOnly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_11

    .line 445
    :cond_ae
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "text/csv"

    .line 446
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.SUBJECT"

    const-string v3, "CrediFlow - relat\u00f3rio de empr\u00e9stimos"

    .line 447
    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.TEXT"

    .line 448
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 449
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, v0}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda10;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Landroid/content/Intent;)V

    invoke-virtual {v1, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_d4
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_d4} :catch_d5

    goto :goto_df

    .line 452
    :catch_d5
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v1, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda11;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;)V

    invoke-virtual {v0, v1}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_df
    return-void
.end method

.method synthetic lambda$loadCapital$4$br-com-guerravpn-crediflow-AdminCapital(Landroid/widget/TextView;Landroid/widget/EditText;)V
    .registers 12

    .line 0
    const-string v0, "capitalTotal"

    :try_start_2
    const-string v1, "/rest/v1/rpc/admin_capital_status"

    .line 68
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-direct {p0, v1, v2}, Lbr/com/guerravpn/crediflow/AdminCapital;->rpcObject(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    .line 69
    invoke-direct {p0, v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->capitalText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    .line 70
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_20

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_20

    const/4 v2, 0x1

    const/4 v5, 0x1

    goto :goto_22

    :cond_20
    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_22
    const-wide/16 v2, 0x0

    if-eqz v5, :cond_2c

    .line 71
    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    move-wide v7, v0

    goto :goto_2d

    :cond_2c
    move-wide v7, v2

    .line 72
    :goto_2d
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v1, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda16;

    move-object v2, v1

    move-object v3, p1

    move-object v6, p2

    invoke-direct/range {v2 .. v8}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda16;-><init>(Landroid/widget/TextView;Ljava/lang/String;ZLandroid/widget/EditText;D)V

    invoke-virtual {v0, v1}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_3a} :catch_3b

    goto :goto_45

    .line 79
    :catch_3b
    iget-object p2, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda17;

    invoke-direct {v0, p1}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda17;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p2, v0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_45
    return-void
.end method

.method synthetic lambda$saveCapital$5$br-com-guerravpn-crediflow-AdminCapital(Landroid/widget/TextView;Ljava/lang/String;ZLandroid/widget/EditText;)V
    .registers 5

    .line 125
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_a

    const-string p1, ""

    .line 126
    invoke-virtual {p4, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 127
    :cond_a
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    if-eqz p3, :cond_11

    const-string p2, "Capital total limpo."

    goto :goto_13

    :cond_11
    const-string p2, "Capital total salvo."

    :goto_13
    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 128
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$saveCapital$6$br-com-guerravpn-crediflow-AdminCapital(Landroid/widget/TextView;)V
    .registers 4

    .line 0
    const-string v0, "N\u00e3o foi poss\u00edvel salvar o capital agora. Verifique a internet e tente de novo."

    .line 132
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    const-string v0, "N\u00e3o foi poss\u00edvel salvar o capital."

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 135
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$saveCapital$7$br-com-guerravpn-crediflow-AdminCapital(Ljava/lang/Double;Landroid/widget/TextView;ZLandroid/widget/EditText;)V
    .registers 12

    .line 120
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "p_amount"

    if-nez p1, :cond_b

    .line 121
    sget-object p1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_b
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "/rest/v1/rpc/admin_set_capital_total"

    .line 122
    invoke-direct {p0, p1, v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->rpcObject(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    .line 123
    invoke-direct {p0, p1}, Lbr/com/guerravpn/crediflow/AdminCapital;->capitalText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    .line 124
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v6, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda8;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda8;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Landroid/widget/TextView;Ljava/lang/String;ZLandroid/widget/EditText;)V

    invoke-virtual {p1, v6}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_27} :catch_28

    goto :goto_32

    .line 131
    :catch_28
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance p3, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda9;

    invoke-direct {p3, p0, p2}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda9;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Landroid/widget/TextView;)V

    invoke-virtual {p1, p3}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_32
    return-void
.end method

.method synthetic lambda$saveClientLimit$13$br-com-guerravpn-crediflow-AdminCapital(Lorg/json/JSONObject;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    const/4 p3, 0x1

    .line 359
    invoke-direct {p0, p1, p2, p3}, Lbr/com/guerravpn/crediflow/AdminCapital;->saveClientLimit(Lorg/json/JSONObject;Landroid/widget/EditText;Z)V

    return-void
.end method

.method synthetic lambda$saveClientLimit$14$br-com-guerravpn-crediflow-AdminCapital(Ljava/lang/String;Lorg/json/JSONObject;Landroid/widget/EditText;)V
    .registers 6

    .line 354
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Passa do capital"

    .line 355
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 356
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Cancelar"

    const/4 v1, 0x0

    .line 357
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p2, p3}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda5;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Lorg/json/JSONObject;Landroid/widget/EditText;)V

    const-string p2, "Salvar mesmo assim"

    .line 358
    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 360
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$saveClientLimit$15$br-com-guerravpn-crediflow-AdminCapital(Lorg/json/JSONObject;D)V
    .registers 7

    .line 0
    :try_start_0
    const-string v0, "approved_limit"

    .line 370
    invoke-virtual {p1, v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_5

    .line 373
    :catch_5
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Limite salvo: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2, p3}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-static {v0, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    .line 374
    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 375
    invoke-virtual {p0, p1}, Lbr/com/guerravpn/crediflow/AdminCapital;->showClientDetail(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$saveClientLimit$16$br-com-guerravpn-crediflow-AdminCapital()V
    .registers 4

    .line 378
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    const-string v1, "N\u00e3o foi poss\u00edvel salvar o limite agora. Verifique a internet e tente de novo."

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 381
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$saveClientLimit$17$br-com-guerravpn-crediflow-AdminCapital(Lorg/json/JSONObject;DZLandroid/widget/EditText;)V
    .registers 10

    .line 0
    const-string v0, "Esse limite passa do capital total.\n\nCapital total: "

    .line 337
    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "p_application_id"

    const-string v3, "id"

    .line 338
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "p_limit"

    .line 339
    invoke-virtual {v1, v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "p_force"

    .line 340
    invoke-virtual {v1, v2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "/rest/v1/rpc/admin_set_client_limit"

    .line 341
    invoke-direct {p0, v2, v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->rpcObject(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "needsConfirmation"

    const/4 v3, 0x0

    .line 342
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_29} :catch_c5

    const-string v3, "newLimit"

    if-eqz v2, :cond_99

    if-nez p4, :cond_99

    .line 344
    :try_start_2f
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "capitalTotal"

    .line 345
    invoke-static {v1, v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->moneyOrDash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nJ\u00e1 comprometido em limites: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "committedLimits"

    .line 347
    invoke-static {v1, v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->moneyOrDash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nDispon\u00edvel para novos limites: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "availableForLimits"

    .line 349
    invoke-static {v1, v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->moneyOrDash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nFalta: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "shortfall"

    .line 350
    invoke-static {v1, v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->moneyOrDash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\nNovo limite: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 351
    invoke-virtual {v1, v3, p2, p3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide p2

    invoke-static {p2, p3}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " (antes: "

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "previousLimit"

    .line 352
    invoke-static {v1, p2}, Lbr/com/guerravpn/crediflow/AdminCapital;->moneyOrDash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")\n\nSalvar mesmo assim?"

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 354
    iget-object p3, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance p4, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda2;

    invoke-direct {p4, p0, p2, p1, p5}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda2;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Ljava/lang/String;Lorg/json/JSONObject;Landroid/widget/EditText;)V

    invoke-virtual {p3, p4}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_99
    const-string p4, "ok"

    const/4 p5, 0x1

    .line 363
    invoke-virtual {v1, p4, p5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p4

    if-eqz p4, :cond_bd

    .line 366
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_b2

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_b2

    .line 367
    invoke-virtual {v1, v3, p2, p3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide p2

    .line 368
    :cond_b2
    iget-object p4, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance p5, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda3;

    invoke-direct {p5, p0, p1, p2, p3}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda3;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Lorg/json/JSONObject;D)V

    invoke-virtual {p4, p5}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_cf

    .line 364
    :cond_bd
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "limite n\u00e3o salvo"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_c5
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_c5} :catch_c5

    .line 378
    :catch_c5
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance p2, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda4;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;)V

    invoke-virtual {p1, p2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_cf
    return-void
.end method

.method synthetic lambda$showClientDetail$10$br-com-guerravpn-crediflow-AdminCapital(Landroid/widget/TextView;DD)V
    .registers 6

    .line 293
    invoke-direct/range {p0 .. p5}, Lbr/com/guerravpn/crediflow/AdminCapital;->updateExcess(Landroid/widget/TextView;DD)V

    return-void
.end method

.method synthetic lambda$showClientDetail$12$br-com-guerravpn-crediflow-AdminCapital(Ljava/lang/String;Lorg/json/JSONObject;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 21

    .line 0
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v0, p2

    const-string v1, "/rest/v1/loans?select=id,principal,total_amount,status,requested_at,first_due_date&user_id=eq."

    .line 274
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 276
    :try_start_d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&order=requested_at.desc&limit=100"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    const-wide/16 v12, 0x0

    move-wide v5, v12

    const/4 v1, 0x0

    .line 280
    :goto_26
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v2
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_2a} :catch_141

    const-string v14, "status"

    if-ge v1, v2, :cond_50

    .line 281
    :try_start_2e
    invoke-virtual {v10, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 282
    invoke-virtual {v2, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "active"

    .line 283
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_46

    const-string v4, "late"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4d

    :cond_46
    const-string v3, "principal"

    .line 284
    invoke-virtual {v2, v3, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_4c} :catch_141

    add-double/2addr v5, v2

    :cond_4d
    add-int/lit8 v1, v1, 0x1

    goto :goto_26

    :cond_50
    :try_start_50
    const-string v1, "_principal"

    .line 288
    invoke-virtual {v0, v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_55} :catch_55

    :catch_55
    :try_start_55
    const-string v1, "approved_limit"

    .line 292
    invoke-virtual {v0, v1, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    .line 293
    iget-object v15, v7, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda14;

    move-object v0, v2

    move-object/from16 v1, p0

    move-object v11, v2

    move-object/from16 v2, p3

    invoke-direct/range {v0 .. v6}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda14;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Landroid/widget/TextView;DD)V

    invoke-virtual {v15, v11}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    const-string v0, "Empr\u00e9stimos\n"

    .line 294
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "Nenhum empr\u00e9stimo.\n"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7b
    const/4 v0, 0x0

    .line 296
    :goto_7c
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v1
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_80} :catch_141

    const-string v2, "\n"

    const-string v3, "\u2022 "

    const-string v4, " \u00b7 "

    if-ge v0, v1, :cond_d2

    .line 297
    :try_start_88
    invoke-virtual {v10, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 298
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "requested_at"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lbr/com/guerravpn/crediflow/AdminCapital;->dateTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 299
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "total_amount"

    invoke-virtual {v1, v3, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    invoke-static {v5, v6}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 300
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lbr/com/guerravpn/crediflow/AdminCapital;->statusPt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 vence "

    .line 301
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "first_due_date"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->dateOnly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_7c

    .line 304
    :cond_d2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/rest/v1/early_payment_requests?select=payoff_amount,payment_type,status,submitted_at,created_at&user_id=eq."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&order=created_at.desc&limit=100"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const-string v1, "\nPagamentos antecipados\n"

    .line 307
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_fc

    const-string v1, "Nenhum pagamento antecipado.\n"

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_fc
    const/4 v11, 0x0

    .line 309
    :goto_fd
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v11, v1, :cond_146

    .line 310
    invoke-virtual {v0, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 311
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "submitted_at"

    const-string v6, "created_at"

    .line 312
    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 311
    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lbr/com/guerravpn/crediflow/AdminCapital;->dateTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 313
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "payoff_amount"

    invoke-virtual {v1, v5, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    invoke-static {v5, v6}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->statusPt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_13e
    .catch Ljava/lang/Exception; {:try_start_88 .. :try_end_13e} :catch_141

    add-int/lit8 v11, v11, 0x1

    goto :goto_fd

    :catch_141
    const-string v0, "N\u00e3o foi poss\u00edvel carregar o hist\u00f3rico completo."

    .line 317
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 319
    :cond_146
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 320
    iget-object v1, v7, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda15;

    move-object/from16 v3, p4

    invoke-direct {v2, v3, v0}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda15;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showClientDetail$8$br-com-guerravpn-crediflow-AdminCapital(Ljava/lang/String;Landroid/view/View;)V
    .registers 3

    .line 0
    const-string p2, "Ol\u00e1! Aqui \u00e9 do CrediFlow."

    .line 253
    invoke-virtual {p0, p1, p2}, Lbr/com/guerravpn/crediflow/AdminCapital;->openWhatsApp(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showClientDetail$9$br-com-guerravpn-crediflow-AdminCapital(Lorg/json/JSONObject;Landroid/widget/EditText;Landroid/view/View;)V
    .registers 4

    .line 0
    const/4 p3, 0x0

    .line 266
    invoke-direct {p0, p1, p2, p3}, Lbr/com/guerravpn/crediflow/AdminCapital;->saveClientLimit(Lorg/json/JSONObject;Landroid/widget/EditText;Z)V

    return-void
.end method

.method synthetic lambda$showCrashReports$18$br-com-guerravpn-crediflow-AdminCapital(Lorg/json/JSONArray;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    .registers 10

    .line 401
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_c

    const-string p1, "Nenhum erro registrado. Bom sinal."

    .line 402
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 405
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " relat\u00f3rio(s)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x0

    .line 406
    :goto_25
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p2, v0, :cond_9a

    .line 407
    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_32

    goto :goto_97

    .line 409
    :cond_32
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v1}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 410
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Vers\u00e3o "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "app_version"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 build "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "build_code"

    .line 411
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 410
    invoke-virtual {v2, v1, v3}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 412
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "created_at"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lbr/com/guerravpn/crediflow/AdminCapital;->dateTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "exception_type"

    .line 413
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "exception_message"

    .line 414
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 412
    invoke-virtual {v2, v1, v0}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 415
    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_97
    add-int/lit8 p2, p2, 0x1

    goto :goto_25

    :cond_9a
    return-void
.end method

.method synthetic lambda$showCrashReports$20$br-com-guerravpn-crediflow-AdminCapital(Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    .registers 6

    .line 0
    :try_start_0
    const-string v0, "/rest/v1/app_crash_reports?select=app_version,build_code,exception_type,exception_message,created_at&order=created_at.desc&limit=100"

    .line 397
    invoke-virtual {p0, v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 400
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0, v0, p1, p2}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda18;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Lorg/json/JSONArray;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    invoke-virtual {v1, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11

    goto :goto_1b

    .line 419
    :catch_11
    iget-object p2, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda19;

    invoke-direct {v0, p1}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda19;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p2, v0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1b
    return-void
.end method

.method openWhatsApp(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    const-string v0, "?text="

    const-string v1, "https://wa.me/"

    .line 217
    invoke-static {p1}, Lbr/com/guerravpn/crediflow/AdminCapital;->whatsAppNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 218
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1b

    .line 219
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    const-string p2, "Telefone do cliente n\u00e3o dispon\u00edvel."

    invoke-static {p1, p2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 220
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 224
    :cond_1b
    :try_start_1b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_3d

    .line 225
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2c

    goto :goto_3d

    .line 226
    :cond_2c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3f

    :cond_3d
    :goto_3d
    const-string p1, ""

    :goto_3f
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 227
    iget-object p2, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p2, v0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->startActivity(Landroid/content/Intent;)V
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_56} :catch_57

    goto :goto_62

    .line 229
    :catch_57
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    const-string p2, "N\u00e3o foi poss\u00edvel abrir o WhatsApp."

    invoke-static {p1, p2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 230
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_62
    return-void
.end method

.method showClientDetail(Lorg/json/JSONObject;)V
    .registers 18

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const-string v0, "full_name"

    const-string v1, "Cliente"

    .line 237
    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 238
    iget-object v1, v6, Lbr/com/guerravpn/crediflow/AdminCapital;->host:Lbr/com/guerravpn/crediflow/AdminExtra;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "phone"

    .line 239
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "email"

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Clientes"

    const-string v4, "CLIENTE"

    .line 238
    invoke-virtual {v1, v4, v0, v2, v3}, Lbr/com/guerravpn/crediflow/AdminExtra;->page(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 240
    iget-object v0, v6, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v10

    .line 241
    iget-object v0, v6, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v1, "Resumo"

    invoke-virtual {v0, v10, v1}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const-string v0, "approved_limit"

    const-wide/16 v1, 0x0

    .line 242
    invoke-virtual {v7, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    const-string v0, "_principal"

    .line 243
    invoke-virtual {v7, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    const-wide v13, 0x3f747ae147ae147bL    # 0.005

    add-double/2addr v13, v11

    const/4 v15, 0x1

    cmpl-double v0, v4, v13

    if-lez v0, :cond_5e

    const/4 v0, 0x1

    goto :goto_5f

    :cond_5e
    const/4 v0, 0x0

    .line 245
    :goto_5f
    iget-object v3, v6, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_6b

    const-string v0, ""

    goto :goto_82

    :cond_6b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v14, "Limite: "

    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v11, v12}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "\n"

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_82
    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Em aberto: "

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_open"

    .line 246
    invoke-virtual {v7, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    invoke-static {v0, v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nSitua\u00e7\u00e3o: "

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_late"

    .line 247
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a7

    const-string v0, "Atrasado"

    goto :goto_b1

    :cond_a7
    const-string v0, "status"

    .line 248
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->statusPt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_b1
    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 245
    invoke-virtual {v3, v10, v0}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-object/from16 v0, p0

    move-object v1, v10

    move-wide v2, v11

    .line 249
    invoke-virtual/range {v0 .. v5}, Lbr/com/guerravpn/crediflow/AdminCapital;->excessView(Landroid/widget/LinearLayout;DD)Landroid/widget/TextView;

    move-result-object v4

    .line 250
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->whatsAppNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e5

    .line 251
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 252
    iget-object v1, v6, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda21;

    invoke-direct {v2, v6, v0}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda21;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Ljava/lang/String;)V

    const-string v0, "WhatsApp do cliente"

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    :cond_e5
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    iget-object v0, v6, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 258
    iget-object v1, v6, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Alterar limite"

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 259
    iget-object v1, v6, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "O app confere o capital total antes de salvar e avisa se passar."

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 261
    iget-object v1, v6, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Novo limite (R$)"

    const/16 v3, 0x2002

    invoke-virtual {v1, v2, v3}, Lbr/com/guerravpn/crediflow/Ui;->input(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v1

    .line 263
    invoke-static {v11, v12}, Lbr/com/guerravpn/crediflow/AdminCapital;->plainMoney(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 264
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 265
    iget-object v2, v6, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v3, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda22;

    invoke-direct {v3, v6, v7, v1}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda22;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Lorg/json/JSONObject;Landroid/widget/EditText;)V

    const-string v1, "Salvar limite"

    invoke-virtual {v2, v1, v3}, Lbr/com/guerravpn/crediflow/Ui;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 267
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 268
    iget-object v0, v6, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v1, "Carregando hist\u00f3rico..."

    invoke-virtual {v0, v9, v1}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 269
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, v6, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 270
    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 271
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "user_id"

    .line 272
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 273
    new-instance v8, Ljava/lang/Thread;

    new-instance v9, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda23;

    move-object v0, v9

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    invoke-direct/range {v0 .. v5}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda23;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Ljava/lang/String;Lorg/json/JSONObject;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-direct {v8, v9}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 321
    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method showCrashReports()V
    .registers 6

    .line 389
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->host:Lbr/com/guerravpn/crediflow/AdminExtra;

    const-string v1, "Erros capturados no aparelho dos clientes, mais recentes primeiro."

    const-string v2, "Mais"

    const-string v3, "DIAGN\u00d3STICO"

    const-string v4, "Relat\u00f3rios de erro do app"

    invoke-virtual {v0, v3, v4, v1, v2}, Lbr/com/guerravpn/crediflow/AdminExtra;->page(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 391
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Carregando relat\u00f3rios..."

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 392
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminCapital;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 393
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 394
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 395
    new-instance v0, Ljava/lang/Thread;

    new-instance v3, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda13;

    invoke-direct {v3, p0, v1, v2}, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda13;-><init>(Lbr/com/guerravpn/crediflow/AdminCapital;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    invoke-direct {v0, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 422
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
