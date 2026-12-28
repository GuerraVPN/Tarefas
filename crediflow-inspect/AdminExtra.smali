.class public Lbr/com/guerravpn/crediflow/AdminExtra;
.super Ljava/lang/Object;
.source "AdminExtra.java"


# static fields
.field private static final GREEN:I

.field private static final MUTED:I

.field private static final NAVY:I


# instance fields
.field private final act:Lbr/com/guerravpn/crediflow/MainActivityV06;

.field private final capital:Lbr/com/guerravpn/crediflow/AdminCapital;

.field private final ui:Lbr/com/guerravpn/crediflow/Ui;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x14

    const/16 v1, 0x26

    const/4 v2, 0x6

    .line 45
    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lbr/com/guerravpn/crediflow/AdminExtra;->NAVY:I

    const/16 v0, 0xd6

    const/16 v1, 0x8d

    const/16 v2, 0x58

    .line 46
    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lbr/com/guerravpn/crediflow/AdminExtra;->GREEN:I

    const/16 v0, 0xb8

    const/16 v1, 0xcd

    const/16 v2, 0xa9

    .line 47
    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lbr/com/guerravpn/crediflow/AdminExtra;->MUTED:I

    return-void
.end method

.method private constructor <init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V
    .registers 4

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    .line 55
    iget-object v0, p1, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    if-eqz v0, :cond_c

    iget-object v0, p1, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    goto :goto_11

    :cond_c
    new-instance v0, Lbr/com/guerravpn/crediflow/Ui;

    invoke-direct {v0, p1}, Lbr/com/guerravpn/crediflow/Ui;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    :goto_11
    iput-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    .line 56
    new-instance v1, Lbr/com/guerravpn/crediflow/AdminCapital;

    invoke-direct {v1, p1, v0, p0}, Lbr/com/guerravpn/crediflow/AdminCapital;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;Lbr/com/guerravpn/crediflow/Ui;Lbr/com/guerravpn/crediflow/AdminExtra;)V

    iput-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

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

    .line 376
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 377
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

    const-string v3, "Confirme somente se o Pix de "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 378
    invoke-static {p2, p3}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " e o comprovante estiverem corretos. "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-le p2, v2, :cond_46

    .line 381
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " empr\u00e9stimos ser\u00e3o quitados de uma vez."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_48

    :cond_46
    const-string p2, "O empr\u00e9stimo ser\u00e1 encerrado."

    .line 382
    :goto_48
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 378
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string p3, "Cancelar"

    const/4 v0, 0x0

    .line 383
    invoke-virtual {p2, p3, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p3, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda27;

    invoke-direct {p3, p0, p1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda27;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/util/List;)V

    const-string p1, "Confirmar"

    .line 384
    invoke-virtual {p2, p1, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 424
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static dateKey(I)Ljava/lang/String;
    .registers 4

    .line 242
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x6

    .line 243
    invoke-virtual {v0, v1, p0}, Ljava/util/Calendar;->add(II)V

    .line 244
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private dueLocalText()Ljava/lang/String;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 216
    iget-object v1, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    const-string v2, "/rest/v1/loans?select=total_amount,status,first_due_date&limit=1000"

    invoke-virtual {v1, v2}, Lbr/com/guerravpn/crediflow/AdminCapital;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    .line 218
    invoke-static {v2}, Lbr/com/guerravpn/crediflow/AdminExtra;->dateKey(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    .line 219
    invoke-static {v4}, Lbr/com/guerravpn/crediflow/AdminExtra;->dateKey(I)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    .line 224
    :goto_1b
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v7, v14, :cond_7d

    .line 225
    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    const-string v15, "status"

    .line 226
    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v5, "active"

    .line 227
    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_40

    const-string v5, "late"

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_40

    move-object/from16 v16, v3

    const-wide/16 v2, 0x0

    goto :goto_77

    :cond_40
    const-string v5, "first_due_date"

    .line 228
    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 229
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v15, 0xa

    if-le v6, v15, :cond_52

    invoke-virtual {v5, v2, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 230
    :cond_52
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v15, "total_amount"

    if-eqz v6, :cond_66

    move-object/from16 v16, v3

    const-wide/16 v2, 0x0

    .line 231
    invoke-virtual {v14, v15, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    add-double/2addr v8, v14

    add-int/lit8 v10, v10, 0x1

    goto :goto_77

    :cond_66
    move-object/from16 v16, v3

    const-wide/16 v2, 0x0

    .line 233
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_77

    .line 234
    invoke-virtual {v14, v15, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    add-double/2addr v11, v14

    add-int/lit8 v13, v13, 0x1

    :cond_77
    :goto_77
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v3, v16

    const/4 v2, 0x0

    goto :goto_1b

    .line 238
    :cond_7d
    invoke-static/range {v8 .. v13}, Lbr/com/guerravpn/crediflow/AdminCapital;->dueText(DIDI)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static inject(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V
    .registers 3

    .line 62
    :try_start_0
    new-instance v0, Lbr/com/guerravpn/crediflow/AdminExtra;

    invoke-direct {v0, p0}, Lbr/com/guerravpn/crediflow/AdminExtra;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    invoke-direct {v0, p1}, Lbr/com/guerravpn/crediflow/AdminExtra;->injectInto(Landroid/widget/LinearLayout;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_8

    :catch_8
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
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    invoke-virtual {v0, p1}, Lbr/com/guerravpn/crediflow/AdminCapital;->addCapitalCard(Landroid/widget/LinearLayout;)V

    .line 77
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 78
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Clientes e confer\u00eancia"

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 79
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda7;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    const-string v3, "Clientes"

    invoke-virtual {v1, v3, v2}, Lbr/com/guerravpn/crediflow/Ui;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda8;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    const-string v3, "Comprovantes pendentes"

    invoke-virtual {v1, v3, v2}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda9;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    const-string v3, "Relat\u00f3rios de erro do app"

    invoke-virtual {v1, v3, v2}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda10;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    const-string v3, "Exportar relat\u00f3rio CSV"

    invoke-virtual {v1, v3, v2}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    new-instance v0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda11;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/widget/LinearLayout;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$loadSummary$10(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 2

    .line 197
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showClients$21([Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 4

    .line 447
    sget-object p3, Lbr/com/guerravpn/crediflow/AdminCapital;->PT:Ljava/util/Locale;

    invoke-virtual {p1, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    aput-object p1, p0, p3

    .line 448
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$showClients$22(Landroid/widget/TextView;)V
    .registers 2

    const-string v0, "N\u00e3o foi poss\u00edvel carregar os clientes. Verifique a internet."

    .line 488
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showPendingProofs$13(Landroid/widget/TextView;)V
    .registers 2

    const-string v0, "N\u00e3o foi poss\u00edvel carregar os comprovantes. Verifique a internet."

    .line 316
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private loadSummary(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 4

    .line 154
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p2}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda22;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/widget/TextView;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 198
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private renderClients(Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V
    .registers 34

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    .line 496
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const-string v2, ""

    if-nez p4, :cond_d

    move-object v3, v2

    goto :goto_17

    .line 497
    :cond_d
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lbr/com/guerravpn/crediflow/AdminCapital;->PT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_17
    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    .line 500
    :goto_1b
    invoke-virtual/range {p3 .. p3}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v7, v11, :cond_197

    move-object/from16 v11, p3

    .line 501
    invoke-virtual {v11, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    if-nez v12, :cond_2f

    move-object/from16 v18, v2

    :goto_2b
    move-object/from16 v19, v3

    goto/16 :goto_ba

    :cond_2f
    const-string v13, "full_name"

    const-string v14, "Cliente"

    .line 503
    invoke-virtual {v12, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "phone"

    .line 504
    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "email"

    .line 505
    invoke-virtual {v12, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v4, "status"

    .line 506
    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "_late"

    .line 507
    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 508
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7e

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v18, v2

    const-string v2, " "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v6, Lbr/com/guerravpn/crediflow/AdminCapital;->PT:Ljava/util/Locale;

    invoke-virtual {v2, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_80

    goto :goto_2b

    :cond_7e
    move-object/from16 v18, v2

    :cond_80
    const-string v2, "ativos"

    .line 509
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v6, "active"

    move-object/from16 v19, v3

    const-string v3, "approved"

    if-eqz v2, :cond_9b

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9b

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9b

    goto :goto_ba

    :cond_9b
    const-string v2, "pendentes"

    .line 510
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b0

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ba

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b0

    goto :goto_ba

    :cond_b0
    const-string v2, "atrasados"

    .line 511
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c3

    if-nez v5, :cond_c3

    :cond_ba
    :goto_ba
    move-object/from16 v2, p1

    move v3, v7

    move-wide/from16 v26, v9

    const-wide/16 v10, 0x0

    goto/16 :goto_18d

    :cond_c3
    add-int/lit8 v8, v8, 0x1

    const-string v2, "_open"

    move v3, v7

    const-wide/16 v6, 0x0

    .line 513
    invoke-virtual {v12, v2, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v16

    add-double v9, v9, v16

    .line 514
    iget-object v6, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v6}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 515
    iget-object v7, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v7, v6, v13}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const-string v7, "approved_limit"

    move v13, v8

    move-wide/from16 v26, v9

    const-wide/16 v8, 0x0

    .line 516
    invoke-virtual {v12, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v22

    const-string v7, "_principal"

    .line 517
    invoke-virtual {v12, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v24

    const-wide v7, 0x3f747ae147ae147bL    # 0.005

    add-double v7, v22, v7

    cmpl-double v9, v24, v7

    if-lez v9, :cond_f9

    const/4 v7, 0x1

    goto :goto_fa

    :cond_f9
    const/4 v7, 0x0

    .line 519
    :goto_fa
    iget-object v8, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_108

    goto :goto_109

    :cond_108
    move-object v15, v14

    :goto_109
    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v7, :cond_111

    move-object/from16 v10, v18

    goto :goto_123

    .line 520
    :cond_111
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v15, "\nLimite: "

    invoke-direct {v10, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {v22 .. v23}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    :goto_123
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "\nEm aberto: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v10, 0x0

    .line 521
    invoke-virtual {v12, v2, v10, v11}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\nSitua\u00e7\u00e3o: "

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_142

    const-string v2, "Atrasado"

    goto :goto_146

    .line 522
    :cond_142
    invoke-static {v4}, Lbr/com/guerravpn/crediflow/AdminCapital;->statusPt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_146
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 519
    invoke-virtual {v8, v6, v2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    if-eqz v7, :cond_15b

    .line 523
    iget-object v2, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    move-object/from16 v20, v2

    move-object/from16 v21, v6

    invoke-virtual/range {v20 .. v25}, Lbr/com/guerravpn/crediflow/AdminCapital;->excessView(Landroid/widget/LinearLayout;DD)Landroid/widget/TextView;

    :cond_15b
    if-eqz v5, :cond_177

    .line 525
    invoke-static {v14}, Lbr/com/guerravpn/crediflow/AdminCapital;->whatsAppNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_177

    .line 527
    iget-object v2, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v4, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda2;

    invoke-direct {v4, v0, v14}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda2;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/lang/String;)V

    const-string v5, "WhatsApp do cliente"

    invoke-virtual {v2, v5, v4}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 531
    :cond_177
    iget-object v2, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v4, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda3;

    invoke-direct {v4, v0, v12}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda3;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Lorg/json/JSONObject;)V

    const-string v5, "Ver detalhe e hist\u00f3rico"

    invoke-virtual {v2, v5, v4}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v2, p1

    .line 532
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v8, v13

    :goto_18d
    add-int/lit8 v7, v3, 0x1

    move-object/from16 v2, v18

    move-object/from16 v3, v19

    move-wide/from16 v9, v26

    goto/16 :goto_1b

    :cond_197
    move-wide/from16 v26, v9

    if-nez v8, :cond_19e

    const-string v1, "Nenhum cliente encontrado."

    goto :goto_1bb

    .line 535
    :cond_19e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " cliente(s) \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v26 .. v27}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " em aberto"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1bb
    move-object/from16 v2, p2

    .line 534
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private renderPending(Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 323
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move-wide v8, v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 326
    :goto_f
    invoke-virtual/range {p3 .. p3}, Lorg/json/JSONArray;->length()I

    move-result v10

    const-string v11, "payoff_amount"

    const-string v12, "submitted_at"

    if-ge v6, v10, :cond_7b

    move-object/from16 v10, p3

    .line 327
    invoke-virtual {v10, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    if-eqz v13, :cond_78

    const-string v14, "status"

    const-string v15, "pending"

    .line 328
    invoke-virtual {v13, v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_30

    goto :goto_78

    :cond_30
    const-string v14, "proof_path"

    .line 329
    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 330
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_5a

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "user_id"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "|"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 331
    :cond_5a
    invoke-interface {v2, v14}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_68

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2, v14, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    :cond_68
    invoke-interface {v2, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 333
    invoke-virtual {v13, v11, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    add-double/2addr v8, v11

    add-int/lit8 v7, v7, 0x1

    :cond_78
    :goto_78
    add-int/lit8 v6, v6, 0x1

    goto :goto_f

    :cond_7b
    if-nez v7, :cond_83

    const-string v2, "Nenhum comprovante pendente. Tudo conferido."

    .line 337
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 340
    :cond_83
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " comprovante(s) pendente(s) \u00b7 total "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8, v9}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 341
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1bf

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 344
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const-string v7, ""

    move-wide v8, v3

    move-object v10, v7

    :cond_ba
    :goto_ba
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_e3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/json/JSONObject;

    .line 345
    invoke-virtual {v13, v11, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    add-double/2addr v8, v14

    const-string v14, "created_at"

    .line 346
    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 347
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_e1

    invoke-virtual {v13, v10}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v14

    if-gez v14, :cond_ba

    :cond_e1
    move-object v10, v13

    goto :goto_ba

    .line 349
    :cond_e3
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    const-string v13, "profile"

    .line 350
    invoke-virtual {v6, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    const-string v14, "full_name"

    if-eqz v13, :cond_f8

    .line 351
    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    goto :goto_fc

    .line 352
    :cond_f8
    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    :goto_fc
    const-string v15, "phone"

    if-eqz v13, :cond_105

    .line 353
    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_109

    .line 354
    :cond_105
    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 355
    :goto_109
    iget-object v13, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v13}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v13

    .line 356
    iget-object v15, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_130

    .line 357
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Pagar todos \u00b7 "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " empr\u00e9stimos"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_132

    :cond_130
    const-string v3, "Comprovante pendente"

    .line 356
    :goto_132
    invoke-virtual {v15, v13, v3}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 359
    iget-object v3, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_143

    goto :goto_154

    :cond_143
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "\n"

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_154
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "Total: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 360
    invoke-static {v8, v9}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\nEnviado "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v10}, Lbr/com/guerravpn/crediflow/AdminCapital;->waitText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " \u00b7 "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 361
    invoke-static {v10}, Lbr/com/guerravpn/crediflow/AdminCapital;->dateTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 359
    invoke-virtual {v3, v13, v5}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 362
    invoke-static {v6}, Lbr/com/guerravpn/crediflow/AdminCapital;->whatsAppNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_19c

    .line 364
    iget-object v3, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v5, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda0;

    invoke-direct {v5, v0, v6}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda0;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/lang/String;)V

    const-string v6, "WhatsApp do cliente"

    invoke-virtual {v3, v6, v5}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 369
    :cond_19c
    iget-object v3, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v4, :cond_1a7

    const-string v4, "Confirmar todos"

    goto :goto_1a9

    :cond_1a7
    const-string v4, "Confirmar"

    :goto_1a9
    new-instance v5, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda1;

    invoke-direct {v5, v0, v2, v8, v9}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda1;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/util/List;D)V

    invoke-virtual {v3, v4, v5}, Lbr/com/guerravpn/crediflow/Ui;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v2, p1

    .line 371
    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    goto/16 :goto_a6

    :cond_1bf
    return-void
.end method

.method private showAdminHome()V
    .registers 3

    .line 101
    :try_start_0
    new-instance v0, Lbr/com/guerravpn/crediflow/AdminUi;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v0, v1}, Lbr/com/guerravpn/crediflow/AdminUi;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/AdminUi;->show()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    goto :goto_10

    .line 103
    :catch_b
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->showHome()V

    :goto_10
    return-void
.end method

.method private showClients()V
    .registers 16

    const-string v0, "Clientes"

    const-string v1, "Busque por nome, telefone ou e-mail e filtre por situa\u00e7\u00e3o."

    const-string v2, "CLIENTES"

    .line 430
    invoke-virtual {p0, v2, v0, v1, v0}, Lbr/com/guerravpn/crediflow/AdminExtra;->page(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 432
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Buscar por nome ou telefone"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lbr/com/guerravpn/crediflow/Ui;->input(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v1

    .line 433
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v2, 0x1

    new-array v11, v2, [Ljava/lang/String;

    const-string v4, "todos"

    aput-object v4, v11, v3

    .line 435
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v12, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 436
    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 437
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 438
    iget-object v4, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v5, "Carregando clientes..."

    invoke-virtual {v4, v0, v5}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v13

    .line 439
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v6, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 440
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 441
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-array v0, v2, [Lorg/json/JSONArray;

    .line 442
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    aput-object v4, v0, v3

    .line 443
    new-instance v14, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda4;

    move-object v4, v14

    move-object v5, p0

    move-object v7, v13

    move-object v8, v0

    move-object v9, v1

    move-object v10, v11

    invoke-direct/range {v4 .. v10}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda4;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/widget/LinearLayout;Landroid/widget/TextView;[Lorg/json/JSONArray;Landroid/widget/EditText;[Ljava/lang/String;)V

    const/4 v4, 0x4

    new-array v5, v4, [Ljava/lang/String;

    const-string v6, "Todos"

    aput-object v6, v5, v3

    const-string v6, "Ativos"

    aput-object v6, v5, v2

    const/4 v2, 0x2

    const-string v6, "Pendentes"

    aput-object v6, v5, v2

    const/4 v2, 0x3

    const-string v6, "Atrasados"

    aput-object v6, v5, v2

    :goto_68
    if-ge v3, v4, :cond_7d

    .line 445
    aget-object v2, v5, v3

    .line 446
    iget-object v6, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v7, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda5;

    invoke-direct {v7, v11, v2, v14}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda5;-><init>([Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v6, v2, v7}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    .line 450
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_68

    .line 452
    :cond_7d
    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$1;

    invoke-direct {v2, p0, v14}, Lbr/com/guerravpn/crediflow/AdminExtra$1;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 457
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0, v14, v13}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda6;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;[Lorg/json/JSONArray;Ljava/lang/Runnable;Landroid/widget/TextView;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 491
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private showMore()V
    .registers 6

    const-string v0, "Mais"

    const-string v1, "Capital total, relat\u00f3rios e exporta\u00e7\u00e3o."

    const-string v2, "ADMINISTRA\u00c7\u00c3O"

    .line 139
    invoke-virtual {p0, v2, v0, v1, v0}, Lbr/com/guerravpn/crediflow/AdminExtra;->page(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 141
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    invoke-virtual {v1, v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->addCapitalCard(Landroid/widget/LinearLayout;)V

    .line 142
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v1}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 143
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v3, "Relat\u00f3rios e confer\u00eancia"

    invoke-virtual {v2, v1, v3}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 144
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v3, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda18;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    const-string v4, "Relat\u00f3rios de erro do app"

    invoke-virtual {v2, v4, v3}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v3, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda19;

    invoke-direct {v3, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda19;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    const-string v4, "Exportar relat\u00f3rio CSV"

    invoke-virtual {v2, v4, v3}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 146
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v3, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda20;

    invoke-direct {v3, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda20;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    const-string v4, "Comprovantes pendentes"

    invoke-virtual {v2, v4, v3}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 147
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v3, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda21;

    invoke-direct {v3, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda21;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    const-string v4, "Clientes"

    invoke-virtual {v2, v4, v3}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 148
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private showPendingProofs()V
    .registers 5

    const-string v0, "S\u00f3 pendentes, agrupados por comprovante. Confirme somente depois de conferir o Pix."

    const-string v1, "Comprovantes"

    const-string v2, "CONFER\u00caNCIA"

    const-string v3, "Comprovantes pendentes"

    .line 296
    invoke-virtual {p0, v2, v3, v0, v1}, Lbr/com/guerravpn/crediflow/AdminExtra;->page(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 299
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const-string v2, "Carregando comprovantes..."

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 300
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 301
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 302
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 303
    new-instance v0, Ljava/lang/Thread;

    new-instance v3, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda24;

    invoke-direct {v3, p0, v2, v1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda24;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-direct {v0, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 319
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private summaryLocal()Ljava/lang/String;
    .registers 33
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v12, p0

    .line 248
    iget-object v0, v12, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    const-string v1, "/rest/v1/loans?select=id,total_amount,principal,status,first_due_date,settlement_amount&limit=1000"

    invoke-virtual {v0, v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    .line 257
    invoke-static {v1}, Lbr/com/guerravpn/crediflow/AdminExtra;->dateKey(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 258
    invoke-static {v3}, Lbr/com/guerravpn/crediflow/AdminExtra;->dateKey(I)Ljava/lang/String;

    move-result-object v3

    .line 259
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/32 v6, 0x240c8400

    add-long/2addr v4, v6

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    .line 261
    :goto_2b
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v15, v1, :cond_bd

    .line 262
    invoke-virtual {v0, v15}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v6, "status"

    .line 263
    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "active"

    .line 264
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    move-object/from16 v25, v0

    const-string v0, "late"

    if-nez v7, :cond_51

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_51

    move-wide/from16 v26, v13

    const/4 v13, 0x0

    goto :goto_b3

    :cond_51
    const-string v7, "total_amount"

    move-wide/from16 v26, v13

    const-wide/16 v12, 0x0

    .line 265
    invoke-virtual {v1, v7, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v28

    add-double v8, v8, v28

    const-string v7, "first_due_date"

    .line 267
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 268
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    const/16 v14, 0xa

    if-le v13, v14, :cond_71

    const/4 v13, 0x0

    invoke-virtual {v12, v13, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    goto :goto_72

    :cond_71
    const/4 v13, 0x0

    .line 269
    :goto_72
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7d

    add-double v16, v16, v28

    add-int/lit8 v18, v18, 0x1

    goto :goto_87

    .line 272
    :cond_7d
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_87

    add-double v19, v19, v28

    add-int/lit8 v21, v21, 0x1

    .line 276
    :cond_87
    :goto_87
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->parseDate(Ljava/lang/String;)J

    move-result-wide v30

    .line 277
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_af

    const-wide/16 v0, 0x0

    cmp-long v6, v30, v0

    if-lez v6, :cond_a4

    invoke-static {}, Lbr/com/guerravpn/crediflow/AdminCapital;->startOfToday()J

    move-result-wide v6

    cmp-long v12, v30, v6

    if-gez v12, :cond_a4

    goto :goto_af

    :cond_a4
    cmp-long v6, v30, v0

    if-lez v6, :cond_b3

    cmp-long v0, v30, v4

    if-gtz v0, :cond_b3

    add-double v10, v10, v28

    goto :goto_b3

    :cond_af
    :goto_af
    add-double v0, v26, v28

    move-wide/from16 v26, v0

    :cond_b3
    :goto_b3
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v12, p0

    move-object/from16 v0, v25

    move-wide/from16 v13, v26

    goto/16 :goto_2b

    :cond_bd
    move-wide/from16 v26, v13

    const/4 v13, 0x0

    .line 283
    iget-object v0, v12, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    const-string v1, "/rest/v1/early_payment_requests?select=payoff_amount,status&status=eq.pending&limit=500"

    invoke-virtual {v0, v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    const-wide/16 v13, 0x0

    .line 286
    :goto_cb
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_e1

    .line 287
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "payoff_amount"

    const-wide/16 v4, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    add-double/2addr v13, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_cb

    .line 289
    :cond_e1
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/high16 v22, -0x4010000000000000L    # -1.0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v24

    move-object/from16 v0, p0

    move-wide v1, v8

    move-wide v3, v10

    move-wide/from16 v5, v26

    move-wide/from16 v7, v22

    move/from16 v9, v24

    move-wide v10, v13

    invoke-direct/range {v0 .. v11}, Lbr/com/guerravpn/crediflow/AdminExtra;->summaryText(DDDDID)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
    invoke-static/range {v16 .. v21}, Lbr/com/guerravpn/crediflow/AdminCapital;->dueText(DIDI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private summaryText(DDDDID)Ljava/lang/String;
    .registers 18

    move v0, p9

    .line 203
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n"

    const-wide/16 v3, 0x0

    cmpl-double v5, p1, v3

    if-ltz v5, :cond_1d

    const-string v5, "A receber: "

    .line 204
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1, p2}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1d
    cmpl-double v5, p3, v3

    if-ltz v5, :cond_30

    const-string v5, "Vencendo em 7 dias: "

    .line 205
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3, p4}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_30
    cmpl-double v5, p5, v3

    if-ltz v5, :cond_43

    const-string v5, "Atrasado: "

    .line 206
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p5, p6}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_43
    cmpl-double v5, p7, v3

    if-ltz v5, :cond_56

    const-string v5, "Recebido no m\u00eas: "

    .line 207
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p7, p8}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_56
    if-ltz v0, :cond_70

    const-string v2, "Comprovantes pendentes: "

    .line 209
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    cmpl-double v0, p10, v3

    if-ltz v0, :cond_70

    const-string v0, " \u00b7 "

    .line 210
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p10 .. p11}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 212
    :cond_70
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private tabBar(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 13

    .line 108
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 109
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x1e

    const/16 v3, 0x36

    const/16 v4, 0xa

    .line 110
    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 111
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-virtual {v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41200000    # 10.0f

    mul-float v2, v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 112
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v2, 0x4

    new-array v3, v2, [[Ljava/lang/String;

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/String;

    const-string v6, "\u2302"

    aput-object v6, v5, v1

    const-string v6, "In\u00edcio"

    const/4 v7, 0x1

    aput-object v6, v5, v7

    aput-object v5, v3, v1

    new-array v5, v4, [Ljava/lang/String;

    const-string v6, "\u2713"

    aput-object v6, v5, v1

    const-string v6, "Comprovantes"

    aput-object v6, v5, v7

    aput-object v5, v3, v7

    new-array v5, v4, [Ljava/lang/String;

    const-string v6, "\u2630"

    aput-object v6, v5, v1

    const-string v6, "Clientes"

    aput-object v6, v5, v7

    aput-object v5, v3, v4

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "\u22ef"

    aput-object v5, v4, v1

    const-string v5, "Mais"

    aput-object v5, v4, v7

    const/4 v5, 0x3

    aput-object v4, v3, v5

    const/4 v4, 0x0

    :goto_66
    if-ge v4, v2, :cond_c3

    .line 115
    aget-object v5, v3, v4

    .line 116
    aget-object v6, v5, v7

    .line 117
    new-instance v8, Landroid/widget/TextView;

    iget-object v9, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 118
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v5, v5, v1

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\n"

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v5, 0x11

    .line 119
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v5, 0x41500000    # 13.0f

    .line 120
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 121
    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9f

    .line 122
    sget v9, Lbr/com/guerravpn/crediflow/AdminExtra;->GREEN:I

    goto :goto_a1

    :cond_9f
    sget v9, Lbr/com/guerravpn/crediflow/AdminExtra;->MUTED:I

    :goto_a1
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v5, :cond_aa

    const/4 v5, 0x0

    .line 123
    invoke-virtual {v8, v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 124
    :cond_aa
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    new-instance v5, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda17;

    invoke-direct {v5, p0, v6, p1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda17;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_66

    :cond_c3
    return-object v0
.end method


# virtual methods
.method synthetic lambda$confirmGroup$17$br-com-guerravpn-crediflow-AdminExtra(Ljava/lang/String;I)V
    .registers 5

    .line 417
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    if-nez p1, :cond_16

    .line 418
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " pagamento(s) confirmado(s)."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2a

    .line 419
    :cond_16
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " confirmado(s); falhou: "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2a
    const/4 p2, 0x1

    .line 417
    invoke-static {v0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 420
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 421
    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showPendingProofs()V

    return-void
.end method

.method synthetic lambda$confirmGroup$18$br-com-guerravpn-crediflow-AdminExtra(Ljava/util/List;)V
    .registers 9

    .line 0
    const-string v0, ""

    const-string v1, "approved"

    const-string v2, "id"

    const/4 v3, 0x0

    .line 390
    :try_start_7
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 391
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_10
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_24

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_10

    .line 392
    :cond_24
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "requestIds"

    .line 393
    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "decision"

    .line 394
    invoke-virtual {v5, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "note"

    .line 395
    invoke-virtual {v5, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "/functions/v1/admin-review-early-payment"

    .line 396
    iget-object v6, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-object v6, v6, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lbr/com/guerravpn/crediflow/Api;->post(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v4

    if-eqz v4, :cond_4f

    .line 398
    invoke-virtual {v4}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v4

    if-eqz v4, :cond_4f

    .line 399
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    goto :goto_8c

    .line 401
    :cond_4f
    new-instance v4, Ljava/lang/Exception;

    const-string v5, "group endpoint unavailable"

    invoke-direct {v4, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_57} :catch_57

    .line 404
    :catch_57
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v4, 0x0

    :cond_5c
    :goto_5c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    .line 405
    iget-object v6, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-object v6, v6, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    .line 406
    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 405
    invoke-static {v6, v5, v1, v0}, Lbr/com/guerravpn/crediflow/Api;->adminReviewEarlyPayment(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v5

    if-eqz v5, :cond_7f

    .line 407
    invoke-virtual {v5}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v6

    if-eqz v6, :cond_7f

    add-int/lit8 v4, v4, 0x1

    goto :goto_5c

    :cond_7f
    if-nez v3, :cond_5c

    if-eqz v5, :cond_88

    .line 410
    invoke-virtual {v5}, Lbr/com/guerravpn/crediflow/Api$Resp;->errorMessage()Ljava/lang/String;

    move-result-object v3

    goto :goto_5c

    :cond_88
    const-string v3, "erro de rede"

    goto :goto_5c

    :cond_8b
    move p1, v4

    .line 416
    :goto_8c
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v1, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, v3, p1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda23;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$confirmGroup$19$br-com-guerravpn-crediflow-AdminExtra(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 384
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda13;

    invoke-direct {p3, p0, p1}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda13;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/util/List;)V

    invoke-direct {p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 423
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$injectInto$0$br-com-guerravpn-crediflow-AdminExtra(Landroid/view/View;)V
    .registers 2

    .line 79
    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showClients()V

    return-void
.end method

.method synthetic lambda$injectInto$1$br-com-guerravpn-crediflow-AdminExtra(Landroid/view/View;)V
    .registers 2

    .line 80
    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showPendingProofs()V

    return-void
.end method

.method synthetic lambda$injectInto$2$br-com-guerravpn-crediflow-AdminExtra(Landroid/view/View;)V
    .registers 2

    .line 81
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/AdminCapital;->showCrashReports()V

    return-void
.end method

.method synthetic lambda$injectInto$3$br-com-guerravpn-crediflow-AdminExtra(Landroid/view/View;)V
    .registers 2

    .line 82
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/AdminCapital;->exportCsv()V

    return-void
.end method

.method synthetic lambda$injectInto$4$br-com-guerravpn-crediflow-AdminExtra(Landroid/widget/LinearLayout;)V
    .registers 3

    .line 0
    :try_start_0
    const-string v0, "In\u00edcio"

    .line 88
    invoke-direct {p0, v0}, Lbr/com/guerravpn/crediflow/AdminExtra;->tabBar(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_9

    :catch_9
    return-void
.end method

.method synthetic lambda$loadSummary$11$br-com-guerravpn-crediflow-AdminExtra(Landroid/widget/TextView;)V
    .registers 21

    .line 0
    move-object/from16 v12, p0

    const-string v13, "dueTodayAmount"

    const-string v14, "capitalTotal"

    :try_start_6
    const-string v0, "/functions/v1/admin-summary"

    .line 158
    iget-object v1, v12, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-object v1, v1, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {v0, v1}, Lbr/com/guerravpn/crediflow/Api;->get(Ljava/lang/String;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v0

    if-eqz v0, :cond_103

    .line 159
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v1

    if-eqz v1, :cond_103

    .line 160
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;

    move-result-object v15

    const-string v0, "pendingProofs"

    .line 161
    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "receivableAmount"

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    .line 162
    invoke-virtual {v15, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    const-string v1, "dueNext7DaysAmount"

    .line 163
    invoke-virtual {v15, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    const-string v1, "overdueAmount"

    .line 164
    invoke-virtual {v15, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    const-string v1, "receivedThisMonthAmount"

    .line 165
    invoke-virtual {v15, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    const/4 v1, -0x1

    if-eqz v0, :cond_48

    const-string v2, "count"

    .line 166
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    move/from16 v18, v1

    goto :goto_4a

    :cond_48
    const/16 v18, -0x1

    :goto_4a
    if-eqz v0, :cond_57

    const-string v1, "amount"

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    .line 167
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    move-wide/from16 v16, v0

    goto :goto_5b

    :cond_57
    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    move-wide/from16 v16, v2

    :goto_5b
    move-object/from16 v0, p0

    move-wide v1, v4

    move-wide v3, v6

    move-wide v5, v8

    move-wide v7, v10

    move/from16 v9, v18

    move-wide/from16 v10, v16

    .line 162
    invoke-direct/range {v0 .. v11}, Lbr/com/guerravpn/crediflow/AdminExtra;->summaryText(DDDDID)Ljava/lang/String;

    move-result-object v0

    .line 168
    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6d} :catch_108

    const-string v2, "\n"

    const-string v3, "dueTomorrowAmount"

    const-wide/16 v4, 0x0

    if-nez v1, :cond_93

    :try_start_75
    invoke-virtual {v15, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_75 .. :try_end_79} :catch_108

    if-eqz v1, :cond_7c

    goto :goto_93

    .line 176
    :cond_7c
    :try_start_7c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct/range {p0 .. p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->dueLocalText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_7c .. :try_end_92} :catch_be

    goto :goto_be

    .line 169
    :cond_93
    :goto_93
    :try_start_93
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    const-string v0, "dueTodayCount"

    const/4 v2, 0x0

    .line 170
    invoke-virtual {v15, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 171
    invoke-virtual {v15, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    const-string v0, "dueTomorrowCount"

    .line 172
    invoke-virtual {v15, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    .line 169
    invoke-static/range {v6 .. v11}, Lbr/com/guerravpn/crediflow/AdminCapital;->dueText(DIDI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 180
    :catch_be
    :goto_be
    invoke-virtual {v15, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10f

    invoke-virtual {v15, v14}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10f

    .line 181
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nCapital total: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    invoke-static {v2, v3}, Lbr/com/guerravpn/crediflow/AdminCapital;->money(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 comprometido em limites: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "committedLimits"

    .line 183
    invoke-static {v15, v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->moneyOrDash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 dispon\u00edvel: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "availableForLimits"

    .line 184
    invoke-static {v15, v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->moneyOrDash(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_10f

    .line 187
    :cond_103
    invoke-direct/range {p0 .. p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->summaryLocal()Ljava/lang/String;

    move-result-object v0
    :try_end_107
    .catch Ljava/lang/Exception; {:try_start_93 .. :try_end_107} :catch_108

    goto :goto_10f

    .line 191
    :catch_108
    :try_start_108
    invoke-direct/range {p0 .. p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->summaryLocal()Ljava/lang/String;

    move-result-object v0
    :try_end_10c
    .catch Ljava/lang/Exception; {:try_start_108 .. :try_end_10c} :catch_10d

    goto :goto_10f

    :catch_10d
    const-string v0, "N\u00e3o foi poss\u00edvel carregar o resumo agora."

    .line 197
    :cond_10f
    :goto_10f
    iget-object v1, v12, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda16;

    move-object/from16 v3, p1

    invoke-direct {v2, v3, v0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda16;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$page$26$br-com-guerravpn-crediflow-AdminExtra()V
    .registers 1

    .line 543
    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showAdminHome()V

    return-void
.end method

.method synthetic lambda$page$27$br-com-guerravpn-crediflow-AdminExtra(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 3

    .line 555
    :try_start_0
    invoke-direct {p0, p2}, Lbr/com/guerravpn/crediflow/AdminExtra;->tabBar(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_7

    :catch_7
    return-void
.end method

.method synthetic lambda$renderClients$24$br-com-guerravpn-crediflow-AdminExtra(Ljava/lang/String;Landroid/view/View;)V
    .registers 4

    .line 527
    iget-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    const-string v0, "Ol\u00e1! Seu empr\u00e9stimo no CrediFlow est\u00e1 vencido. Consegue regularizar hoje?"

    invoke-virtual {p2, p1, v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->openWhatsApp(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$renderClients$25$br-com-guerravpn-crediflow-AdminExtra(Lorg/json/JSONObject;Landroid/view/View;)V
    .registers 3

    .line 531
    iget-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    invoke-virtual {p2, p1}, Lbr/com/guerravpn/crediflow/AdminCapital;->showClientDetail(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$renderPending$15$br-com-guerravpn-crediflow-AdminExtra(Ljava/lang/String;Landroid/view/View;)V
    .registers 4

    .line 364
    iget-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    const-string v0, "Ol\u00e1! Recebi seu comprovante no CrediFlow e j\u00e1 vou conferir."

    invoke-virtual {p2, p1, v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->openWhatsApp(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$renderPending$16$br-com-guerravpn-crediflow-AdminExtra(Ljava/util/List;DLandroid/view/View;)V
    .registers 5

    .line 370
    invoke-direct {p0, p1, p2, p3}, Lbr/com/guerravpn/crediflow/AdminExtra;->confirmGroup(Ljava/util/List;D)V

    return-void
.end method

.method synthetic lambda$showClients$20$br-com-guerravpn-crediflow-AdminExtra(Landroid/widget/LinearLayout;Landroid/widget/TextView;[Lorg/json/JSONArray;Landroid/widget/EditText;[Ljava/lang/String;)V
    .registers 13

    .line 0
    const/4 v0, 0x0

    .line 443
    aget-object v4, p3, v0

    .line 444
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    aget-object v6, p5, v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    .line 443
    invoke-direct/range {v1 .. v6}, Lbr/com/guerravpn/crediflow/AdminExtra;->renderClients(Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showClients$23$br-com-guerravpn-crediflow-AdminExtra([Lorg/json/JSONArray;Ljava/lang/Runnable;Landroid/widget/TextView;)V
    .registers 26

    .line 0
    move-object/from16 v0, p0

    .line 459
    :try_start_2
    iget-object v1, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    const-string v2, "/rest/v1/credit_applications?select=id,user_id,status,email,full_name,phone,approved_limit,created_at&order=created_at.desc&limit=500"

    invoke-virtual {v1, v2}, Lbr/com/guerravpn/crediflow/AdminCapital;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 462
    iget-object v2, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    const-string v3, "/rest/v1/loans?select=id,user_id,principal,total_amount,status,first_due_date&limit=1000"

    invoke-virtual {v2, v3}, Lbr/com/guerravpn/crediflow/AdminCapital;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 464
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 465
    :goto_19
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_1d} :catch_c7

    const/4 v7, 0x2

    const-string v10, "user_id"

    const-wide/16 v11, 0x0

    const/4 v13, 0x1

    if-ge v5, v6, :cond_7b

    .line 466
    :try_start_25
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 467
    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 468
    invoke-interface {v3, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_3a

    invoke-interface {v3, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [D

    goto :goto_3d

    :cond_3a
    const/4 v14, 0x3

    new-array v14, v14, [D

    :goto_3d
    const-string v15, "status"

    .line 469
    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v8, "active"

    .line 470
    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_49} :catch_c7

    const-string v9, "late"

    if-nez v8, :cond_53

    :try_start_4d
    invoke-virtual {v9, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6b

    .line 471
    :cond_53
    aget-wide v18, v14, v4

    const-string v8, "total_amount"

    invoke-virtual {v6, v8, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v20

    add-double v18, v18, v20

    aput-wide v18, v14, v4

    .line 473
    aget-wide v18, v14, v7

    const-string v8, "principal"

    invoke-virtual {v6, v8, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    add-double v18, v18, v11

    aput-wide v18, v14, v7

    .line 475
    :cond_6b
    invoke-virtual {v9, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_75

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    aput-wide v6, v14, v13

    .line 476
    :cond_75
    invoke-interface {v3, v10, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto :goto_19

    :cond_7b
    const/4 v2, 0x0

    .line 478
    :goto_7c
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v2, v5, :cond_bd

    .line 479
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 480
    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [D

    const-string v8, "_open"

    if-nez v6, :cond_96

    move-wide v14, v11

    goto :goto_98

    .line 481
    :cond_96
    aget-wide v14, v6, v4

    :goto_98
    invoke-virtual {v5, v8, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v8, "_late"

    if-eqz v6, :cond_a9

    .line 482
    aget-wide v14, v6, v13

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    cmpl-double v9, v14, v16

    if-nez v9, :cond_ab

    const/4 v9, 0x1

    goto :goto_ac

    :cond_a9
    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    :cond_ab
    const/4 v9, 0x0

    :goto_ac
    invoke-virtual {v5, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v8, "_principal"

    if-nez v6, :cond_b5

    move-wide v14, v11

    goto :goto_b7

    .line 483
    :cond_b5
    aget-wide v14, v6, v7

    :goto_b7
    invoke-virtual {v5, v8, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7c

    .line 485
    :cond_bd
    aput-object v1, p1, v4

    .line 486
    iget-object v1, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    move-object/from16 v2, p2

    invoke-virtual {v1, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_c6
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_c6} :catch_c7

    goto :goto_d3

    .line 488
    :catch_c7
    iget-object v1, v0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda12;

    move-object/from16 v3, p3

    invoke-direct {v2, v3}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda12;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_d3
    return-void
.end method

.method synthetic lambda$showMore$6$br-com-guerravpn-crediflow-AdminExtra(Landroid/view/View;)V
    .registers 2

    .line 144
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/AdminCapital;->showCrashReports()V

    return-void
.end method

.method synthetic lambda$showMore$7$br-com-guerravpn-crediflow-AdminExtra(Landroid/view/View;)V
    .registers 2

    .line 145
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/AdminCapital;->exportCsv()V

    return-void
.end method

.method synthetic lambda$showMore$8$br-com-guerravpn-crediflow-AdminExtra(Landroid/view/View;)V
    .registers 2

    .line 146
    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showPendingProofs()V

    return-void
.end method

.method synthetic lambda$showMore$9$br-com-guerravpn-crediflow-AdminExtra(Landroid/view/View;)V
    .registers 2

    .line 147
    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showClients()V

    return-void
.end method

.method synthetic lambda$showPendingProofs$12$br-com-guerravpn-crediflow-AdminExtra(Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;)V
    .registers 4

    .line 314
    invoke-direct {p0, p1, p2, p3}, Lbr/com/guerravpn/crediflow/AdminExtra;->renderPending(Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;)V

    return-void
.end method

.method synthetic lambda$showPendingProofs$14$br-com-guerravpn-crediflow-AdminExtra(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 6

    .line 305
    :try_start_0
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-object v0, v0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {v0}, Lbr/com/guerravpn/crediflow/Api;->adminEarlyPayments(Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 306
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_21

    .line 307
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "items"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    :goto_22
    if-nez v0, :cond_2c

    .line 309
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->capital:Lbr/com/guerravpn/crediflow/AdminCapital;

    const-string v1, "/rest/v1/early_payment_requests?select=id,loan_id,user_id,payoff_amount,payment_type,status,proof_path,submitted_at,created_at&status=eq.pending&order=created_at.asc&limit=500"

    invoke-virtual {v0, v1}, Lbr/com/guerravpn/crediflow/AdminCapital;->getArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 314
    :cond_2c
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0, p1, p2, v0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda25;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;)V

    invoke-virtual {v1, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_36} :catch_37

    goto :goto_41

    .line 316
    :catch_37
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    new-instance v0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda26;

    invoke-direct {v0, p2}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda26;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_41
    return-void
.end method

.method synthetic lambda$tabBar$5$br-com-guerravpn-crediflow-AdminExtra(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .registers 4

    .line 127
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    return-void

    :cond_7
    const-string p2, "In\u00edcio"

    .line 128
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_13

    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showAdminHome()V

    goto :goto_2e

    :cond_13
    const-string p2, "Comprovantes"

    .line 129
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1f

    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showPendingProofs()V

    goto :goto_2e

    :cond_1f
    const-string p2, "Clientes"

    .line 130
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2b

    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showClients()V

    goto :goto_2e

    .line 131
    :cond_2b
    invoke-direct {p0}, Lbr/com/guerravpn/crediflow/AdminExtra;->showMore()V

    :goto_2e
    return-void
.end method

.method page(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 8

    .line 542
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 543
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    new-instance v2, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda14;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;)V

    invoke-virtual {v1, v0, v2}, Lbr/com/guerravpn/crediflow/Ui;->back(Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    .line 544
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {v1, v0, p1}, Lbr/com/guerravpn/crediflow/Ui;->eyebrow(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 545
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    const/16 v1, 0x1e

    invoke-virtual {p1, v0, p2, v1}, Lbr/com/guerravpn/crediflow/Ui;->title(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    .line 546
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->ui:Lbr/com/guerravpn/crediflow/Ui;

    invoke-virtual {p1, v0, p3}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 547
    new-instance p1, Landroid/widget/ScrollView;

    iget-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-direct {p1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 548
    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 549
    sget p2, Lbr/com/guerravpn/crediflow/AdminExtra;->NAVY:I

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 550
    iget-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra;->act:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-virtual {p2, p1}, Lbr/com/guerravpn/crediflow/MainActivityV06;->setContentView(Landroid/view/View;)V

    .line 553
    new-instance p1, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda15;

    invoke-direct {p1, p0, v0, p4}, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda15;-><init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    return-object v0
.end method
