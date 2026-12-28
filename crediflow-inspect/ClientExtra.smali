.class public Lbr/com/guerravpn/crediflow/ClientExtra;
.super Ljava/lang/Object;
.source "ClientExtra.java"


# static fields
.field private static final CURRENT_BUILD:I = 0xce

.field private static final SUPPORT_URL:Ljava/lang/String; = "https://wa.me/5555920028349"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkLimitExcess(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V
    .registers 4

    .line 132
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda11;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 182
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static clientPage(Lbr/com/guerravpn/crediflow/MainActivityV06;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 6

    .line 225
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    goto :goto_c

    :cond_7
    new-instance v0, Lbr/com/guerravpn/crediflow/Ui;

    invoke-direct {v0, p0}, Lbr/com/guerravpn/crediflow/Ui;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    .line 226
    :goto_c
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->page()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x1e

    .line 227
    invoke-virtual {v0, v1, p1, v2}, Lbr/com/guerravpn/crediflow/Ui;->title(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    .line 228
    invoke-virtual {v0, v1, p2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 229
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 230
    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 231
    invoke-virtual {p0, p1}, Lbr/com/guerravpn/crediflow/MainActivityV06;->setContentView(Landroid/view/View;)V

    return-object v1
.end method

.method public static injectBottomNav(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 15

    .line 190
    :try_start_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 191
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x1e

    const/16 v3, 0x36

    const/16 v4, 0xa

    .line 192
    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 193
    invoke-virtual {p0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41200000    # 10.0f

    mul-float v2, v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 194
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

    const-string v6, "\u2630"

    aput-object v6, v5, v1

    const-string v6, "Empr\u00e9stimos"

    aput-object v6, v5, v7

    aput-object v5, v3, v7

    new-array v5, v4, [Ljava/lang/String;

    const-string v6, "%"

    aput-object v6, v5, v1

    const-string v6, "Simular"

    aput-object v6, v5, v7

    aput-object v5, v3, v4

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "\ud83d\udc64"

    aput-object v5, v4, v1

    const-string v5, "Perfil"

    aput-object v5, v4, v7

    const/4 v5, 0x3

    aput-object v4, v3, v5

    const/4 v4, 0x0

    :goto_62
    if-ge v4, v2, :cond_cd

    .line 197
    aget-object v5, v3, v4

    .line 198
    aget-object v6, v5, v7

    .line 199
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 200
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

    .line 201
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v5, 0x41500000    # 13.0f

    .line 202
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 203
    invoke-virtual {v6, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a1

    const/16 v9, 0xd6

    const/16 v10, 0x8d

    const/16 v11, 0x58

    .line 205
    invoke-static {v11, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    goto :goto_ab

    :cond_a1
    const/16 v9, 0xb8

    const/16 v10, 0xcd

    const/16 v11, 0xa9

    .line 206
    invoke-static {v11, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    .line 204
    :goto_ab
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v5, :cond_b4

    const/4 v5, 0x0

    .line 207
    invoke-virtual {v8, v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 208
    :cond_b4
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    new-instance v5, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda1;

    invoke-direct {v5, v6, p2, p0}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Ljava/lang/String;Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_62

    .line 219
    :cond_cd
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_d0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d0} :catch_d0

    :catch_d0
    return-void
.end method

.method public static injectHome(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V
    .registers 4

    .line 81
    invoke-static {p0, p1}, Lbr/com/guerravpn/crediflow/ClientExtra;->checkLimitExcess(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V

    .line 82
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda4;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 120
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static injectLogin(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;)V
    .registers 10

    .line 51
    :try_start_0
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    goto :goto_c

    :cond_7
    new-instance v0, Lbr/com/guerravpn/crediflow/Ui;

    invoke-direct {v0, p0}, Lbr/com/guerravpn/crediflow/Ui;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    :goto_c
    const/4 v1, 0x5

    .line 52
    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "emailAddress"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 53
    invoke-virtual {p2, v2}, Landroid/widget/EditText;->setAutofillHints([Ljava/lang/String;)V

    const/4 p2, 0x6

    .line 54
    invoke-virtual {p3, p2}, Landroid/widget/EditText;->setImeOptions(I)V

    new-array p2, v1, [Ljava/lang/String;

    const-string v2, "password"

    aput-object v2, p2, v4

    .line 55
    invoke-virtual {p3, p2}, Landroid/widget/EditText;->setAutofillHints([Ljava/lang/String;)V

    new-array p2, v1, [Z

    aput-boolean v4, p2, v4

    const-string v1, "Mostrar senha"

    .line 57
    new-instance v2, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda9;

    invoke-direct {v2, p2, p3}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda9;-><init>([ZLandroid/widget/EditText;)V

    invoke-virtual {v0, v1, v2}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object p2

    .line 65
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p2, "Esqueci minha senha"

    .line 66
    new-instance p3, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda10;

    invoke-direct {p3, p4, p0}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda10;-><init>(Landroid/widget/TextView;Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    invoke-virtual {v0, p2, p3}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p0, "Use o e-mail aprovado no cadastro. Se a sess\u00e3o expirar, entre novamente com e-mail e senha."

    .line 73
    invoke-virtual {v0, p1, p0}, Lbr/com/guerravpn/crediflow/Ui;->caption(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4d} :catch_4d

    :catch_4d
    return-void
.end method

.method public static injectProfile(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V
    .registers 5

    .line 41
    :try_start_0
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    goto :goto_c

    :cond_7
    new-instance v0, Lbr/com/guerravpn/crediflow/Ui;

    invoke-direct {v0, p0}, Lbr/com/guerravpn/crediflow/Ui;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    :goto_c
    const-string v1, "Suporte no WhatsApp"

    .line 42
    new-instance v2, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda5;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    invoke-virtual {v0, v1, v2}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1a} :catch_1a

    :catch_1a
    return-void
.end method

.method static synthetic lambda$checkLimitExcess$6(Lbr/com/guerravpn/crediflow/MainActivityV06;DDLandroid/widget/LinearLayout;)V
    .registers 10

    const-string v0, "Limite "

    .line 161
    :try_start_2
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    if-eqz v1, :cond_9

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    goto :goto_e

    :cond_9
    new-instance v1, Lbr/com/guerravpn/crediflow/Ui;

    invoke-direct {v1, p0}, Lbr/com/guerravpn/crediflow/Ui;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    .line 162
    :goto_e
    invoke-virtual {v1}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v2

    const-string v3, "Acima do limite"

    .line 163
    invoke-virtual {v1, v2, v3}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 164
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 165
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lbr/com/guerravpn/crediflow/ClientExtra;->money(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 pegou "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-double p1, p3, p1

    .line 166
    invoke-static {p1, p2}, Lbr/com/guerravpn/crediflow/ClientExtra;->money(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " a mais (comprometido "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    invoke-static {p3, p4}, Lbr/com/guerravpn/crediflow/ClientExtra;->money(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 165
    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p0, 0xff

    const/16 p1, 0x46

    .line 168
    invoke-static {p0, p1, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p0, 0x41800000    # 16.0f

    .line 169
    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p0, 0x0

    const/4 p1, 0x1

    .line 170
    invoke-virtual {v3, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 171
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p0, "Voc\u00ea est\u00e1 acima do limite aprovado. Novos empr\u00e9stimos podem ficar bloqueados at\u00e9 regularizar."

    .line 172
    invoke-virtual {v1, v2, p0}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 175
    invoke-virtual {p5}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    const/4 p1, 0x2

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-virtual {p5, v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_77} :catch_77

    :catch_77
    return-void
.end method

.method static synthetic lambda$checkLimitExcess$7(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V
    .registers 15

    const-string v0, "limit_amount"

    const-string v1, "/rest/v1/loans?select=principal,status&user_id=eq."

    const-string v2, "/rest/v1/credit_limits?select=limit_amount&user_id=eq."

    .line 134
    :try_start_6
    iget-object v3, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->userId:Ljava/lang/String;

    if-eqz v3, :cond_d6

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->userId:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_14

    goto/16 :goto_d6

    .line 135
    :cond_14
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->userId:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&active=eq.true&limit=1"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {v2, v3}, Lbr/com/guerravpn/crediflow/Api;->get(Ljava/lang/String;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v2

    if-eqz v2, :cond_d6

    .line 138
    invoke-virtual {v2}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v3

    if-eqz v3, :cond_d6

    invoke-virtual {v2}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_d6

    .line 139
    invoke-virtual {v2}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_47

    goto/16 :goto_d6

    .line 140
    :cond_47
    invoke-virtual {v2}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_d6

    .line 141
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5a

    goto/16 :goto_d6

    :cond_5a
    const-wide/16 v4, 0x0

    .line 142
    invoke-virtual {v2, v0, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    cmpg-double v0, v8, v4

    if-gtz v0, :cond_65

    return-void

    .line 144
    :cond_65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->userId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&limit=200"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {v0, v1}, Lbr/com/guerravpn/crediflow/Api;->get(Ljava/lang/String;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v0

    if-eqz v0, :cond_d6

    .line 146
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v1

    if-eqz v1, :cond_d6

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_8d

    goto :goto_d6

    .line 148
    :cond_8d
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v0

    move-wide v10, v4

    .line 149
    :goto_92
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v3, v1, :cond_bf

    .line 150
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_9f

    goto :goto_bc

    :cond_9f
    const-string v2, "status"

    .line 152
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "active"

    .line 153
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b5

    const-string v6, "late"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_bc

    :cond_b5
    const-string v2, "principal"

    .line 154
    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    add-double/2addr v10, v1

    :cond_bc
    :goto_bc
    add-int/lit8 v3, v3, 0x1

    goto :goto_92

    :cond_bf
    const-wide v0, 0x3f747ae147ae147bL    # 0.005

    add-double/2addr v0, v8

    cmpg-double v2, v10, v0

    if-gtz v2, :cond_ca

    return-void

    .line 159
    :cond_ca
    new-instance v0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda8;

    move-object v6, v0

    move-object v7, p0

    move-object v12, p1

    invoke-direct/range {v6 .. v12}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda8;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;DDLandroid/widget/LinearLayout;)V

    invoke-virtual {p0, v0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_d5
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_d5} :catch_d6

    nop

    :catch_d6
    :cond_d6
    :goto_d6
    return-void
.end method

.method static synthetic lambda$injectBottomNav$8(Ljava/lang/String;Ljava/lang/String;Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/view/View;)V
    .registers 4

    .line 211
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    return-void

    :cond_7
    const-string p1, "In\u00edcio"

    .line 212
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    invoke-virtual {p2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->showHome()V

    goto :goto_2e

    :cond_13
    const-string p1, "Perfil"

    .line 213
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    invoke-virtual {p2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->showProfile()V

    goto :goto_2e

    :cond_1f
    const-string p1, "Empr\u00e9stimos"

    .line 214
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    invoke-static {p2}, Lbr/com/guerravpn/crediflow/ClientExtra;->showLoans(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    goto :goto_2e

    .line 215
    :cond_2b
    invoke-static {p2}, Lbr/com/guerravpn/crediflow/ClientExtra;->showSimulate(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    :goto_2e
    return-void
.end method

.method static synthetic lambda$injectHome$3(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/view/View;)V
    .registers 3

    .line 105
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lbr/com/guerravpn/crediflow/UpdateActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lbr/com/guerravpn/crediflow/MainActivityV06;->startActivity(Landroid/content/Intent;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    goto :goto_15

    :catch_b
    const-string p1, "Abra Meu perfil > Atualiza\u00e7\u00f5es."

    const/4 v0, 0x1

    .line 107
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 109
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_15
    return-void
.end method

.method static synthetic lambda$injectHome$4(Lbr/com/guerravpn/crediflow/MainActivityV06;ZLjava/lang/String;Landroid/widget/LinearLayout;)V
    .registers 7

    .line 95
    :try_start_0
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    goto :goto_c

    :cond_7
    new-instance v0, Lbr/com/guerravpn/crediflow/Ui;

    invoke-direct {v0, p0}, Lbr/com/guerravpn/crediflow/Ui;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    .line 96
    :goto_c
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v1

    if-eqz p1, :cond_15

    const-string v2, "Atualiza\u00e7\u00e3o necess\u00e1ria"

    goto :goto_17

    :cond_15
    const-string v2, "Aviso"

    .line 97
    :goto_17
    invoke-virtual {v0, v1, v2}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    if-eqz p1, :cond_1e

    const-string p2, "Esta vers\u00e3o n\u00e3o \u00e9 mais suportada. Atualize o CrediFlow em Meu perfil > Atualiza\u00e7\u00f5es para continuar."

    .line 98
    :cond_1e
    invoke-virtual {v0, v1, p2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    if-eqz p1, :cond_31

    const-string p1, "Atualizar agora"

    .line 103
    new-instance p2, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda7;

    invoke-direct {p2, p0}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda7;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    invoke-virtual {v0, p1, p2}, Lbr/com/guerravpn/crediflow/Ui;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    :cond_31
    invoke-virtual {p3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    const/4 p1, 0x2

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-virtual {p3, v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3d} :catch_3d

    :catch_3d
    return-void
.end method

.method static synthetic lambda$injectHome$5(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V
    .registers 6

    :try_start_0
    const-string v0, "/functions/v1/crediflow-center?manifest=1&channel=beta&current=206"

    .line 84
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {v0, v1}, Lbr/com/guerravpn/crediflow/Api;->get(Ljava/lang/String;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v0

    if-eqz v0, :cond_4b

    .line 86
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v1

    if-eqz v1, :cond_4b

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_17

    goto :goto_4b

    .line 87
    :cond_17
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "clientMessage"

    const-string v2, "message"

    const-string v3, ""

    .line 89
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 88
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "minimumSupportedVersionCode"

    const/4 v3, 0x0

    .line 90
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v2, 0xce

    if-le v0, v2, :cond_35

    const/4 v3, 0x1

    :cond_35
    if-nez v3, :cond_42

    .line 92
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_42

    return-void

    .line 93
    :cond_42
    new-instance v0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, v3, v1, p1}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda0;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;ZLjava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-virtual {p0, v0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4a} :catch_4b

    nop

    :catch_4b
    :cond_4b
    :goto_4b
    return-void
.end method

.method static synthetic lambda$injectLogin$1([ZLandroid/widget/EditText;Landroid/view/View;)V
    .registers 5

    const/4 v0, 0x0

    .line 58
    aget-boolean v1, p0, v0

    xor-int/lit8 v1, v1, 0x1

    aput-boolean v1, p0, v0

    if-eqz v1, :cond_c

    const/16 v1, 0x91

    goto :goto_e

    :cond_c
    const/16 v1, 0x81

    .line 59
    :goto_e
    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 62
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 63
    check-cast p2, Landroid/widget/Button;

    aget-boolean p0, p0, v0

    if-eqz p0, :cond_25

    const-string p0, "Ocultar senha"

    goto :goto_27

    :cond_25
    const-string p0, "Mostrar senha"

    :goto_27
    invoke-virtual {p2, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$injectLogin$2(Landroid/widget/TextView;Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/view/View;)V
    .registers 3

    if-eqz p0, :cond_7

    const-string p2, "Para recuperar o acesso, fale com o suporte no WhatsApp. Nunca compartilhe sua senha."

    .line 68
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    :cond_7
    invoke-static {p1}, Lbr/com/guerravpn/crediflow/ClientExtra;->openSupport(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    return-void
.end method

.method static synthetic lambda$injectProfile$0(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/view/View;)V
    .registers 2

    .line 42
    invoke-static {p0}, Lbr/com/guerravpn/crediflow/ClientExtra;->openSupport(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    return-void
.end method

.method static synthetic lambda$showLoans$9(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/view/View;)V
    .registers 2

    .line 254
    invoke-virtual {p0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->showHome()V

    return-void
.end method

.method static synthetic lambda$showSimulate$10(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 2

    .line 300
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showSimulate$11(Lbr/com/guerravpn/crediflow/MainActivityV06;DILandroid/widget/TextView;)V
    .registers 10

    const-string v0, "Total: "

    .line 286
    :try_start_2
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v1, p1, p2, p3, v2}, Lbr/com/guerravpn/crediflow/Api;->clientLoanPreview(Ljava/lang/String;DILjava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object p1

    if-eqz p1, :cond_52

    .line 287
    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result p2

    if-eqz p2, :cond_52

    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_52

    .line 288
    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;

    move-result-object p1

    .line 289
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p3, "totalAmount"

    const-string v0, "total_amount"

    const-wide/16 v1, 0x0

    .line 290
    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    .line 289
    invoke-virtual {p1, p3, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    invoke-static {v3, v4}, Lbr/com/guerravpn/crediflow/ClientExtra;->money(D)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\nParcela: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "installmentAmount"

    const-string v0, "installment_amount"

    .line 292
    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    .line 291
    invoke-virtual {p1, p3, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    invoke-static {v0, v1}, Lbr/com/guerravpn/crediflow/ClientExtra;->money(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_57

    :cond_52
    const-string p1, "N\u00e3o foi poss\u00edvel simular agora. Tente novamente."
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_54} :catch_55

    goto :goto_57

    :catch_55
    const-string p1, "N\u00e3o foi poss\u00edvel simular agora. Verifique a internet."

    .line 300
    :goto_57
    new-instance p2, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda6;

    invoke-direct {p2, p4, p1}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda6;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$showSimulate$12(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/view/View;)V
    .registers 11

    const-string p4, "."

    .line 274
    :try_start_2
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 275
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, ""

    invoke-virtual {p0, p4, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ","

    invoke-virtual {p0, v0, p4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 274
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 276
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2e} :catch_52

    const-wide/16 p0, 0x0

    cmpg-double p4, v2, p0

    if-lez p4, :cond_4c

    if-lez v4, :cond_4c

    const-string p0, "Simulando..."

    .line 282
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    new-instance p0, Ljava/lang/Thread;

    new-instance p1, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda2;

    move-object v0, p1

    move-object v1, p3

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda2;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;DILandroid/widget/TextView;)V

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 301
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void

    .line 277
    :cond_4c
    :try_start_4c
    new-instance p0, Ljava/lang/NumberFormatException;

    invoke-direct {p0}, Ljava/lang/NumberFormatException;-><init>()V

    throw p0
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_52} :catch_52

    :catch_52
    const-string p0, "Confira o valor e o n\u00famero de parcelas."

    .line 279
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static money(D)Ljava/lang/String;
    .registers 5

    .line 307
    new-instance v0, Ljava/util/Locale;

    const-string v1, "pt"

    const-string v2, "BR"

    invoke-direct {v0, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Ljava/text/NumberFormat;->getCurrencyInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static openSupport(Lbr/com/guerravpn/crediflow/MainActivityV06;)V
    .registers 4

    .line 312
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "https://wa.me/5555920028349"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->startActivity(Landroid/content/Intent;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11

    goto :goto_1b

    :catch_11
    const-string v0, "Suporte no WhatsApp: (055) 9 2002-8349"

    const/4 v1, 0x1

    .line 314
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 315
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_1b
    return-void
.end method

.method private static showLoans(Lbr/com/guerravpn/crediflow/MainActivityV06;)V
    .registers 11

    .line 236
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    goto :goto_c

    :cond_7
    new-instance v0, Lbr/com/guerravpn/crediflow/Ui;

    invoke-direct {v0, p0}, Lbr/com/guerravpn/crediflow/Ui;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    :goto_c
    const-string v1, "Meus empr\u00e9stimos"

    const-string v2, "Acompanhe seus empr\u00e9stimos e vencimentos."

    .line 237
    invoke-static {p0, v1, v2}, Lbr/com/guerravpn/crediflow/ClientExtra;->clientPage(Lbr/com/guerravpn/crediflow/MainActivityV06;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 239
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->currentLoans:Lorg/json/JSONArray;

    if-eqz v2, :cond_75

    .line 240
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_1f

    goto :goto_75

    :cond_1f
    const/4 v3, 0x0

    .line 243
    :goto_20
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_7a

    .line 244
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_2d

    goto :goto_72

    .line 246
    :cond_2d
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v5

    const-string v6, "Empr\u00e9stimo pessoal"

    .line 247
    invoke-virtual {v0, v5, v6}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 248
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Total: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "total_amount"

    const-wide/16 v8, 0x0

    invoke-virtual {v4, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    invoke-static {v7, v8}, Lbr/com/guerravpn/crediflow/ClientExtra;->money(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\nSitua\u00e7\u00e3o: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "status"

    .line 249
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\nVencimento: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "first_due_date"

    .line 250
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 248
    invoke-virtual {v0, v5, v4}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 251
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_72
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    :cond_75
    :goto_75
    const-string v2, "Nenhum empr\u00e9stimo ativo no momento."

    .line 241
    invoke-virtual {v0, v1, v2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 254
    :cond_7a
    new-instance v2, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda12;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    const-string v3, "Solicitar empr\u00e9stimo"

    invoke-virtual {v0, v3, v2}, Lbr/com/guerravpn/crediflow/Ui;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "Empr\u00e9stimos"

    .line 255
    invoke-static {p0, v1, v0}, Lbr/com/guerravpn/crediflow/ClientExtra;->injectBottomNav(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method private static showSimulate(Lbr/com/guerravpn/crediflow/MainActivityV06;)V
    .registers 8

    .line 259
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    goto :goto_c

    :cond_7
    new-instance v0, Lbr/com/guerravpn/crediflow/Ui;

    invoke-direct {v0, p0}, Lbr/com/guerravpn/crediflow/Ui;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    :goto_c
    const-string v1, "Informe o valor e o n\u00famero de parcelas para ver a simula\u00e7\u00e3o."

    const-string v2, "Simular"

    .line 260
    invoke-static {p0, v2, v1}, Lbr/com/guerravpn/crediflow/ClientExtra;->clientPage(Lbr/com/guerravpn/crediflow/MainActivityV06;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v3, "Valor (ex.: 500,00)"

    const/16 v4, 0x2002

    .line 262
    invoke-virtual {v0, v3, v4}, Lbr/com/guerravpn/crediflow/Ui;->input(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v3

    const-string v4, "Parcelas (ex.: 5)"

    const/4 v5, 0x2

    .line 265
    invoke-virtual {v0, v4, v5}, Lbr/com/guerravpn/crediflow/Ui;->input(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v4

    .line 267
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 268
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v5, ""

    .line 269
    invoke-virtual {v0, v1, v5}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 270
    new-instance v6, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda3;

    invoke-direct {v6, v3, v4, v5, p0}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda3;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    invoke-virtual {v0, v2, v6}, Lbr/com/guerravpn/crediflow/Ui;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 303
    invoke-static {p0, v1, v2}, Lbr/com/guerravpn/crediflow/ClientExtra;->injectBottomNav(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method
