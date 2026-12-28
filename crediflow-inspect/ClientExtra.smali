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

    .line 37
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

    .line 183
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

    .line 227
    const/16 v2, 0x1e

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

    .line 232
    return-object v1
.end method

.method public static injectBottomNav(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 15

    .line 190
    :try_start_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 191
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 192
    const/16 v2, 0x1e

    const/16 v3, 0x36

    const/16 v4, 0xa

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

    .line 195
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

    .line 197
    const/4 v4, 0x0

    :goto_62
    if-ge v4, v2, :cond_d0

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

    move-result-object v5

    const-string v9, "\n"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 201
    const/16 v5, 0x11

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 202
    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 203
    invoke-virtual {v6, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 204
    if-eqz v5, :cond_a4

    .line 205
    const/16 v9, 0xd6

    const/16 v10, 0x8d

    const/16 v11, 0x58

    invoke-static {v11, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    goto :goto_ae

    .line 206
    :cond_a4
    const/16 v9, 0xb8

    const/16 v10, 0xcd

    const/16 v11, 0xa9

    invoke-static {v11, v9, v10}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    .line 204
    :goto_ae
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 207
    if-eqz v5, :cond_b7

    const/4 v5, 0x0

    invoke-virtual {v8, v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 208
    :cond_b7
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

    .line 197
    add-int/lit8 v4, v4, 0x1

    goto :goto_62

    .line 219
    :cond_d0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_d3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d3} :catch_d4

    .line 221
    goto :goto_d5

    .line 220
    :catch_d4
    move-exception p0

    .line 222
    :goto_d5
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

    .line 121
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

    .line 52
    :goto_c
    const/4 v1, 0x5

    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 53
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "emailAddress"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {p2, v2}, Landroid/widget/EditText;->setAutofillHints([Ljava/lang/String;)V

    .line 54
    const/4 p2, 0x6

    invoke-virtual {p3, p2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 55
    new-array p2, v1, [Ljava/lang/String;

    const-string v2, "password"

    aput-object v2, p2, v4

    invoke-virtual {p3, p2}, Landroid/widget/EditText;->setAutofillHints([Ljava/lang/String;)V

    .line 56
    new-array p2, v1, [Z

    aput-boolean v4, p2, v4

    .line 57
    const-string v1, "Mostrar senha"

    new-instance v2, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda9;

    invoke-direct {v2, p2, p3}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda9;-><init>([ZLandroid/widget/EditText;)V

    invoke-virtual {v0, v1, v2}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object p2

    .line 65
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 66
    const-string p2, "Esqueci minha senha"

    new-instance p3, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda10;

    invoke-direct {p3, p4, p0}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda10;-><init>(Landroid/widget/TextView;Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    invoke-virtual {v0, p2, p3}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    const-string p0, "Use o e-mail aprovado no cadastro. Se a sess\u00e3o expirar, entre novamente com e-mail e senha."

    invoke-virtual {v0, p1, p0}, Lbr/com/guerravpn/crediflow/Ui;->caption(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4d} :catch_4e

    .line 76
    goto :goto_4f

    .line 75
    :catch_4e
    move-exception p0

    .line 77
    :goto_4f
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

    .line 42
    :goto_c
    const-string v1, "Suporte no WhatsApp"

    new-instance v2, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda5;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    invoke-virtual {v0, v1, v2}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1a} :catch_1b

    .line 44
    goto :goto_1c

    .line 43
    :catch_1b
    move-exception p0

    .line 45
    :goto_1c
    return-void
.end method

.method static synthetic lambda$checkLimitExcess$6(Lbr/com/guerravpn/crediflow/MainActivityV06;DDLandroid/widget/LinearLayout;)V
    .registers 10

    .line 161
    :try_start_0
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->u:Lbr/com/guerravpn/crediflow/Ui;

    goto :goto_c

    :cond_7
    new-instance v0, Lbr/com/guerravpn/crediflow/Ui;

    invoke-direct {v0, p0}, Lbr/com/guerravpn/crediflow/Ui;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    .line 162
    :goto_c
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 163
    const-string v2, "Acima do limite"

    invoke-virtual {v0, v1, v2}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 164
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 165
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Limite "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1, p2}, Lbr/com/guerravpn/crediflow/ClientExtra;->money(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " \u00b7 pegou "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sub-double p1, p3, p1

    .line 166
    invoke-static {p1, p2}, Lbr/com/guerravpn/crediflow/ClientExtra;->money(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " a mais (comprometido "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 167
    invoke-static {p3, p4}, Lbr/com/guerravpn/crediflow/ClientExtra;->money(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 165
    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    const/16 p0, 0xff

    const/16 p1, 0x46

    invoke-static {p0, p1, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 169
    const/high16 p0, 0x41800000    # 16.0f

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 170
    const/4 p0, 0x0

    const/4 p1, 0x1

    invoke-virtual {v2, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 171
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 172
    const-string p0, "Voc\u00ea est\u00e1 acima do limite aprovado. Novos empr\u00e9stimos podem ficar bloqueados at\u00e9 regularizar."

    invoke-virtual {v0, v1, p0}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 175
    invoke-virtual {p5}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    const/4 p1, 0x2

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-virtual {p5, v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_81} :catch_82

    .line 177
    goto :goto_83

    .line 176
    :catch_82
    move-exception p0

    .line 178
    :goto_83
    return-void
.end method

.method static synthetic lambda$checkLimitExcess$7(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V
    .registers 14

    .line 134
    const-string v0, "limit_amount"

    :try_start_2
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->userId:Ljava/lang/String;

    if-eqz v1, :cond_e7

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->userId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    goto/16 :goto_e7

    .line 135
    :cond_10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/rest/v1/credit_limits?select=limit_amount&user_id=eq."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->userId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&active=eq.true&limit=1"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {v1, v2}, Lbr/com/guerravpn/crediflow/Api;->get(Ljava/lang/String;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v1

    .line 138
    if-eqz v1, :cond_e6

    invoke-virtual {v1}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v2

    if-eqz v2, :cond_e6

    invoke-virtual {v1}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_e6

    .line 139
    invoke-virtual {v1}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_4b

    goto/16 :goto_e6

    .line 140
    :cond_4b
    invoke-virtual {v1}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 141
    if-eqz v1, :cond_e5

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5e

    goto/16 :goto_e5

    .line 142
    :cond_5e
    const-wide/16 v3, 0x0

    invoke-virtual {v1, v0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    .line 143
    cmpg-double v0, v7, v3

    if-gtz v0, :cond_69

    return-void

    .line 144
    :cond_69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/rest/v1/loans?select=principal,status&user_id=eq."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->userId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&limit=200"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {v0, v1}, Lbr/com/guerravpn/crediflow/Api;->get(Ljava/lang/String;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v0

    .line 146
    if-eqz v0, :cond_e4

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result v1

    if-eqz v1, :cond_e4

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_99

    goto :goto_e4

    .line 147
    :cond_99
    nop

    .line 148
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v0

    .line 149
    move-wide v9, v3

    :goto_9f
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_cc

    .line 150
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 151
    if-nez v1, :cond_ac

    goto :goto_c9

    .line 152
    :cond_ac
    const-string v5, "status"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 153
    const-string v6, "active"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c2

    const-string v6, "late"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c9

    .line 154
    :cond_c2
    const-string v5, "principal"

    invoke-virtual {v1, v5, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    add-double/2addr v9, v5

    .line 149
    :cond_c9
    :goto_c9
    add-int/lit8 v2, v2, 0x1

    goto :goto_9f

    .line 157
    :cond_cc
    const-wide v0, 0x3f747ae147ae147bL    # 0.005

    add-double/2addr v0, v7

    cmpg-double v2, v9, v0

    if-gtz v2, :cond_d7

    return-void

    .line 158
    :cond_d7
    nop

    .line 159
    new-instance v0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda8;

    move-object v5, v0

    move-object v6, p0

    move-object v11, p1

    invoke-direct/range {v5 .. v11}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda8;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;DDLandroid/widget/LinearLayout;)V

    invoke-virtual {p0, v0}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_e3
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_e3} :catch_e8

    .line 181
    goto :goto_e9

    .line 146
    :cond_e4
    :goto_e4
    return-void

    .line 141
    :cond_e5
    :goto_e5
    return-void

    .line 139
    :cond_e6
    :goto_e6
    return-void

    .line 134
    :cond_e7
    :goto_e7
    return-void

    .line 179
    :catch_e8
    move-exception p0

    .line 182
    :goto_e9
    return-void
.end method

.method static synthetic lambda$injectBottomNav$8(Ljava/lang/String;Ljava/lang/String;Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/view/View;)V
    .registers 4

    .line 211
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    return-void

    .line 212
    :cond_7
    const-string p1, "In\u00edcio"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    invoke-virtual {p2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->showHome()V

    goto :goto_2e

    .line 213
    :cond_13
    const-string p1, "Perfil"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    invoke-virtual {p2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->showProfile()V

    goto :goto_2e

    .line 214
    :cond_1f
    const-string p1, "Empr\u00e9stimos"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    invoke-static {p2}, Lbr/com/guerravpn/crediflow/ClientExtra;->showLoans(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    goto :goto_2e

    .line 215
    :cond_2b
    invoke-static {p2}, Lbr/com/guerravpn/crediflow/ClientExtra;->showSimulate(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    .line 216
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

    .line 110
    goto :goto_16

    .line 106
    :catch_b
    move-exception p1

    .line 107
    const-string p1, "Abra Meu perfil > Atualiza\u00e7\u00f5es."

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 109
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 111
    :goto_16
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

    .line 97
    if-eqz p1, :cond_15

    const-string v2, "Atualiza\u00e7\u00e3o necess\u00e1ria"

    goto :goto_17

    :cond_15
    const-string v2, "Aviso"

    :goto_17
    invoke-virtual {v0, v1, v2}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 98
    if-eqz p1, :cond_1f

    .line 99
    const-string p2, "Esta vers\u00e3o n\u00e3o \u00e9 mais suportada. Atualize o CrediFlow em Meu perfil > Atualiza\u00e7\u00f5es para continuar."

    goto :goto_20

    .line 101
    :cond_1f
    nop

    .line 98
    :goto_20
    invoke-virtual {v0, v1, p2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 102
    if-eqz p1, :cond_33

    .line 103
    const-string p1, "Atualizar agora"

    new-instance p2, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda7;

    invoke-direct {p2, p0}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda7;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    invoke-virtual {v0, p1, p2}, Lbr/com/guerravpn/crediflow/Ui;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    :cond_33
    invoke-virtual {p3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    const/4 p1, 0x2

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-virtual {p3, v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3f} :catch_40

    .line 115
    goto :goto_41

    .line 114
    :catch_40
    move-exception p0

    .line 116
    :goto_41
    return-void
.end method

.method static synthetic lambda$injectHome$5(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V
    .registers 6

    .line 84
    :try_start_0
    const-string v0, "/functions/v1/crediflow-center?manifest=1&channel=beta&current=206"

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    invoke-static {v0, v1}, Lbr/com/guerravpn/crediflow/Api;->get(Ljava/lang/String;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object v0

    .line 86
    if-eqz v0, :cond_4b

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

    .line 88
    const-string v1, "clientMessage"

    const-string v2, "message"

    const-string v3, ""

    .line 89
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 88
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 90
    const-string v2, "minimumSupportedVersionCode"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 91
    const/16 v2, 0xce

    if-le v0, v2, :cond_35

    const/4 v3, 0x1

    .line 92
    :cond_35
    if-nez v3, :cond_42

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
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4a} :catch_4c

    .line 119
    goto :goto_4d

    .line 86
    :cond_4b
    :goto_4b
    return-void

    .line 117
    :catch_4c
    move-exception p0

    .line 120
    :goto_4d
    return-void
.end method

.method static synthetic lambda$injectLogin$1([ZLandroid/widget/EditText;Landroid/view/View;)V
    .registers 5

    .line 58
    const/4 v0, 0x0

    aget-boolean v1, p0, v0

    xor-int/lit8 v1, v1, 0x1

    aput-boolean v1, p0, v0

    .line 59
    if-eqz v1, :cond_c

    .line 60
    const/16 v1, 0x91

    goto :goto_e

    .line 61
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

    .line 64
    return-void
.end method

.method static synthetic lambda$injectLogin$2(Landroid/widget/TextView;Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/view/View;)V
    .registers 3

    .line 67
    if-eqz p0, :cond_7

    .line 68
    const-string p2, "Para recuperar o acesso, fale com o suporte no WhatsApp. Nunca compartilhe sua senha."

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    :cond_7
    invoke-static {p1}, Lbr/com/guerravpn/crediflow/ClientExtra;->openSupport(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    .line 72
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

    .line 286
    :try_start_0
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, p1, p2, p3, v1}, Lbr/com/guerravpn/crediflow/Api;->clientLoanPreview(Ljava/lang/String;DILjava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;

    move-result-object p1

    .line 287
    if-eqz p1, :cond_59

    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z

    move-result p2

    if-eqz p2, :cond_59

    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_59

    .line 288
    invoke-virtual {p1}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;

    move-result-object p1

    .line 289
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Total: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "totalAmount"

    const-string v0, "total_amount"

    .line 290
    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    .line 289
    invoke-virtual {p1, p3, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    invoke-static {v3, v4}, Lbr/com/guerravpn/crediflow/ClientExtra;->money(D)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\nParcela: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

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

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 293
    goto :goto_5b

    .line 294
    :cond_59
    const-string p1, "N\u00e3o foi poss\u00edvel simular agora. Tente novamente."
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5b} :catch_5c

    .line 298
    :goto_5b
    goto :goto_5f

    .line 296
    :catch_5c
    move-exception p1

    .line 297
    const-string p1, "N\u00e3o foi poss\u00edvel simular agora. Verifique a internet."

    .line 299
    :goto_5f
    nop

    .line 300
    new-instance p2, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda6;

    invoke-direct {p2, p4, p1}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda6;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 301
    return-void
.end method

.method static synthetic lambda$showSimulate$12(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/view/View;)V
    .registers 11

    .line 274
    const-string p4, "."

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
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2e} :catch_53

    .line 277
    const-wide/16 p0, 0x0

    cmpg-double p4, v2, p0

    if-lez p4, :cond_4d

    if-lez v4, :cond_4d

    .line 281
    nop

    .line 282
    const-string p0, "Simulando..."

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

    .line 302
    return-void

    .line 277
    :cond_4d
    :try_start_4d
    new-instance p0, Ljava/lang/NumberFormatException;

    invoke-direct {p0}, Ljava/lang/NumberFormatException;-><init>()V

    throw p0
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_53} :catch_53

    .line 278
    :catch_53
    move-exception p0

    .line 279
    const-string p0, "Confira o valor e o n\u00famero de parcelas."

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 280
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

    .line 316
    goto :goto_1c

    .line 313
    :catch_11
    move-exception v0

    .line 314
    const-string v0, "Suporte no WhatsApp: (055) 9 2002-8349"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 315
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 317
    :goto_1c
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

    .line 237
    :goto_c
    const-string v1, "Meus empr\u00e9stimos"

    const-string v2, "Acompanhe seus empr\u00e9stimos e vencimentos."

    invoke-static {p0, v1, v2}, Lbr/com/guerravpn/crediflow/ClientExtra;->clientPage(Lbr/com/guerravpn/crediflow/MainActivityV06;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 239
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/MainActivityV06;->currentLoans:Lorg/json/JSONArray;

    .line 240
    if-eqz v2, :cond_7e

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_1f

    goto :goto_7e

    .line 243
    :cond_1f
    const/4 v3, 0x0

    :goto_20
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_83

    .line 244
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 245
    if-nez v4, :cond_2d

    goto :goto_7b

    .line 246
    :cond_2d
    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/Ui;->card()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 247
    const-string v6, "Empr\u00e9stimo pessoal"

    invoke-virtual {v0, v5, v6}, Lbr/com/guerravpn/crediflow/Ui;->cardTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 248
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Total: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "total_amount"

    const-wide/16 v8, 0x0

    invoke-virtual {v4, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    invoke-static {v7, v8}, Lbr/com/guerravpn/crediflow/ClientExtra;->money(D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\nSitua\u00e7\u00e3o: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 249
    const-string v7, "status"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\nVencimento: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 250
    const-string v7, "first_due_date"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 248
    invoke-virtual {v0, v5, v4}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 251
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 243
    :goto_7b
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    .line 241
    :cond_7e
    :goto_7e
    const-string v2, "Nenhum empr\u00e9stimo ativo no momento."

    invoke-virtual {v0, v1, v2}, Lbr/com/guerravpn/crediflow/Ui;->body(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 254
    :cond_83
    new-instance v2, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda12;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V

    const-string v3, "Solicitar empr\u00e9stimo"

    invoke-virtual {v0, v3, v2}, Lbr/com/guerravpn/crediflow/Ui;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    const-string v0, "Empr\u00e9stimos"

    invoke-static {p0, v1, v0}, Lbr/com/guerravpn/crediflow/ClientExtra;->injectBottomNav(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 256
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

    .line 260
    :goto_c
    const-string v1, "Informe o valor e o n\u00famero de parcelas para ver a simula\u00e7\u00e3o."

    const-string v2, "Simular"

    invoke-static {p0, v2, v1}, Lbr/com/guerravpn/crediflow/ClientExtra;->clientPage(Lbr/com/guerravpn/crediflow/MainActivityV06;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 262
    const-string v3, "Valor (ex.: 500,00)"

    const/16 v4, 0x2002

    invoke-virtual {v0, v3, v4}, Lbr/com/guerravpn/crediflow/Ui;->input(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v3

    .line 265
    const-string v4, "Parcelas (ex.: 5)"

    const/4 v5, 0x2

    invoke-virtual {v0, v4, v5}, Lbr/com/guerravpn/crediflow/Ui;->input(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v4

    .line 267
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 268
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 269
    const-string v5, ""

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

    .line 304
    return-void
.end method
