# CrediFlow — histórico de versões (app Android)

O app é um APK base remendado via smali pelos scripts `patch_beta*.py`
desta pasta, montado pelo workflow
`.github/workflows/crediflow-beta199-fix-build.yml`.
Cada versão nova ganha uma entrada aqui, da mais recente para a mais antiga.

## 2.0.1 (build 206) — atualização no app + painel ADM novo

Branch: `crediflow-2.0.1-fix` · Patch: `patch_201.py`
(base + patch 1.9.5 + patch 2.0.1). **Não publicada** — aguardando
revisão, teste no aparelho, assinatura e upload manual do APK.

- **Atualização dentro do app, sem Chrome:** botão "Baixar e atualizar"
  baixa o APK do manifesto com barrinha de progresso, confere o SHA-256
  e, em 100%, chama o instalador do Android. Autorização de instalar
  pedida uma vez, com retorno automático ao fluxo. Erros (internet,
  espaço, SHA divergente) com mensagem e tentar de novo.
- **Painel ADM no visual aprovado:** resumo financeiro (a receber,
  vencendo em 7 dias, atrasado, recebido no mês, comprovantes
  pendentes), fila de comprovantes só pendentes agrupada por
  comprovante com "Confirmar todos", clientes com busca/filtros,
  detalhe e histórico do cliente, relatórios de erro do app e
  exportar CSV. Datas/valores pt-BR nas telas novas.
- **Telas do cliente:** suporte no WhatsApp no perfil, ajuda no login
  (mostrar senha, recuperação pelo suporte), mensagem para clientes e
  versão mínima vindas do manifesto, versão da tela inicial corrigida.
- **Backend (auditoria ADM):** parcial que atinge a quitação de hoje
  quita, ledger na quitação integral, confirmar todos, resumo no
  servidor, versão mínima/mensagem e inventário de funções — detalhes
  e estado de deploy no relatório da versão. Item
  `register_partial_payment` fora, a pedido de Yuri.
- **Versão consistente:** `versionCode 206` / `versionName 2.0.1`,
  updater `CURRENT=206`, crash report 2.0.1/build 206.
- **Revisão pré-publicação (pedidos de Yuri):** barra de abas inferior
  também no ADM (Início, Comprovantes, Clientes, Mais; atual em verde;
  Início/voltar agora chamam `AdminUi.show()`, não a home do cliente);
  **capital total** definido pelo admin (`app_config.capital_total` +
  RPCs `admin_capital_status`/`admin_set_capital_total`/
  `admin_set_client_limit`, só admin) com verificação ao alterar limite
  — se passar do capital, diálogo com capital/comprometido/disponível/
  falta e "Salvar mesmo assim" explícito, sem bloquear de vez;
  **excesso em vermelho** ("Limite R$ X · pegou R$ Y a mais") na lista/
  detalhe de clientes do ADM e card na home do cliente, pelo principal
  comprometido; ideias ADM: vencendo hoje/amanhã e total a receber hoje
  no resumo (`admin-summary` v2), atalho WhatsApp na fila de
  comprovantes, em atrasados e no detalhe. Capital nasce não definido
  (sem teto até Yuri definir no app); teto vale via RPC nova, fluxos
  legados de limite não passam pela verificação.

## 2.0.0 (build 205) — OFICIAL

Branch: `crediflow-2.0.0-oficial` · Patch: `patch_200.py`
(base + patch 1.9.5 + patch 2.0.0). Versão oficial que consolida o
trabalho das 1.9.12–1.9.14 (mesmo conteúdo da 1.9.14, versionCode 205
para instalar por cima). Publicação: APK assinado + `manifest.json`
na branch `app/releases`; a tela de atualização lê esse manifesto via
`crediflow-center` (sem versão hardcoded).

Desde a 1.9.11 entrou:

- **Crashes corrigidos:** amortização/pagamento antecipado registram de
  verdade (sobrecarga `amount` gravada no `Api.smali`), VerifyError da
  tela de pagamento eliminado (branch não mira mais `move-result*`,
  com QA automático dessa varredura) e crash reporter funcional
  (envio em segundo plano após o login, apaga só após HTTP ok).
- **Amortização de volta** por empréstimo, com valor com vírgula
  ("21,90") funcionando.
- **Fórmula de quitação antecipada:** principal + taxa de excesso
  integral + juros proporcionais aos dias corridos − já pago, nunca
  acima do total do vencimento (antes a taxa era duplicada e não
  havia desconto de dias: total R$ 174,79 → quote R$ 181,10; correto
  R$ 166,40 no exemplo). Edge Functions info v5 / submit v7.
- **Calcular saldo** só mostra quanto continua devendo após pagar o
  valor digitado hoje, usando o quote do servidor.
- **Pagar todos = um pagamento só:** um Pix e um comprovante quitando
  todos os empréstimos ativos/atrasados pelo total de quitação de
  hoje; botão na home abaixo de "Solicitar empréstimo".
- **Botão no vencimento:** verde e escrito só "Pagar" no dia do
  vencimento (ou atrasado); antes, "Pagar antecipado".
- **Tela de atualização:** sempre aponta para a versão mais atual
  publicada (`manifest.json` em `app/releases` via `crediflow-center`),
  com download; rótulo "Instalada" consistente.
- **Versão consistente:** `versionCode 205` / `versionName 2.0.0`,
  updater `CURRENT=205`, crash report identificando 2.0.0/build 205.

## 1.9.14 (build 204) — fórmula de quitação + Pagar todos único

Branch: `crediflow-1.9.14-fix` · Patch: `patch_beta114.py`
(base + patch 1.9.5 + patch 1.9.14). **Não publicada** — aguardando
revisão, teste no aparelho e autorização para assinar/publicar.
Edge Functions de quitação deployadas (info v5, submit v7).

- **Fórmula única de quitação antecipada:** principal + taxa de excesso
  integral + juros proporcionais aos dias corridos − já pago, nunca
  acima do total do vencimento. Antes o servidor fazia
  `(total − pago) + taxa`, duplicando a taxa e sem desconto de dias
  (total R$ 174,79 → quote R$ 181,10; correto em 28/12: R$ 166,40).
- **Calcular saldo** só mostra quanto continua devendo após pagar o
  valor digitado hoje ("Saldo restante após pagar R$ X hoje: R$ Y"),
  usando o quote do servidor; não abre a tela de pagamento.
- **Pagar todos = um pagamento só:** um Pix e um comprovante quitando
  todos os empréstimos ativos/atrasados pelo total de quitação de hoje;
  o servidor vincula o mesmo comprovante a cada empréstimo.
- **Botão no vencimento:** no dia do vencimento (ou atrasado), o botão
  fica verde e escrito só "Pagar"; antes, "Pagar antecipado".
- **Tela de atualização:** rótulo "Instalada" corrigido (estava preso
  em 1.9.5/build 195) e mecanismo de manifesto novo — a
  `crediflow-center` passa a ler o `manifest.json` publicado em
  `app/releases` (antes hardcoded em 1.9.4/build 194, sem download).
  Falta deploy da função + publicar APK/manifest.json (ver relatório).
- **Versão consistente:** `versionCode 204` / `versionName 1.9.14`,
  updater `CURRENT=204`, crash report identificando 1.9.14/build 204.

## 1.9.13 (build 203) — VerifyError + Pagar todos

Branch: `crediflow-1.9.13-fix` · Patch: `patch_beta113.py`
(base + patch 1.9.5 + patch 1.9.13). **Não publicada** — aguardando
revisão, teste no aparelho e autorização para assinar/publicar.

- **Crash da 1.9.12 corrigido (VerifyError):** no envio do comprovante,
  o label `:submit_done` era alvo de `goto` e caía em cima do
  `move-result-object` original, então o ART rejeitava a classe
  `EarlyPaymentUi` inteira — "Calcular saldo" e "Pagar antecipado"
  fechavam o app (confirmado pelos crash reports da 1.9.12). O patch
  agora consome o `move-result-object v3` original na substituição.
- **QA novo:** `qa_smali_branch_targets.py` varre todos os smali e
  falha o build se algum branch mirar `move-result*`/`move-exception`.
- **Botão "Pagar todos"** na home, logo abaixo de "Solicitar
  empréstimo": sem empréstimos ativos, aviso; com um, abre a quitação
  integral; com vários, mostra o saldo total e começa pelo primeiro
  (um comprovante por empréstimo, repetir até quitar todos).
- **Versão consistente:** `versionCode 203` / `versionName 1.9.13`,
  updater `CURRENT=203`, crash report identificando 1.9.13/build 203.

## 1.9.12 (build 202) — estabilização

Branch: `crediflow-1.9.12-fix` · Patch: `patch_beta112.py`
(base + patch 1.9.5 + patch 1.9.12). Testada no aparelho: crash VerifyError ao abrir pagamento (corrigido
na 1.9.13); crash reporter entregou os relatórios.

Correções em relação à 1.9.11 (auditoria de 2026-12-28):

- **Amortização registra de verdade:** o patch agora grava o `Api.smali`
  com a sobrecarga `clientEarlyPayoffSubmit(..., amount)`. Na 1.9.11 ela
  era montada em memória e descartada — o envio do comprovante chamava um
  método inexistente (crash / pagamento não registrado).
- **Botão de amortização de volta:** `LoanPaymentUi.add(...)` reinjetado
  por empréstimo, no mesmo ponto da 1.9.6 estável. O botão enganoso
  "Pagar todos" continua removido.
- **Clique da amortização corrigido:** registrador de `total_amount` não
  é mais sobrescrito antes do `optDouble`; o `replace(",", ".")` agora usa
  o resultado (`move-result-object`), então "21,90" funciona.
- **QA do build sem falso positivo:** a checagem exige a **definição** do
  método em `Api.smali` (antes encontrava só a chamada), confere a injeção
  do botão, o `replace` e o crash reporter.
- **Crash reporter funcional:** envio em thread de fundo, aguardando o
  token de login (até ~30s), e o relatório local só é apagado após
  resposta HTTP ok (`Api$Resp.ok()`).
- **Versão consistente:** `versionCode 202` / `versionName 1.9.12` no
  APK, updater `CURRENT=202` com falha de build se não casar, e relatório
  de crash identificando 1.9.12/build 202.
- **Publicação travada por padrão:** push/PR geram só QA + APK unsigned.
  Assinar e publicar em `app/releases` só via `workflow_dispatch` com
  `publish=true`, após aprovação.

Pendências conhecidas (backend, fora desta versão): fórmula única de
quitação (possível taxa duplicada), ledger também na quitação integral e
chave de idempotência no envio — propostas no PR, sem alteração no
Supabase.

## 1.9.11 (build 201) — investigação (não distribuir)

Branch: `crediflow-beta199-fix-build` · Patch: `patch_beta110.py`.
Fluxo de pagamento integral preservado, amortização isolada e crash
reporter persistente — mas com os defeitos listados na 1.9.12 acima
(método de envio não gravado, botão ausente, QA com falso positivo,
crash reporter sem entrega). Não deve ser distribuída como está.

## 1.9.10 (build 200) / 1.9.9 / 1.9.8

Versões associadas aos relatos de crash em pagamento antecipado,
amortização e abertura. Patches `patch_beta198.py`/`patch_beta199.py`
não fazem parte da linha atual de build.

## 1.9.6 (build 196) — última considerada estável

Patch: `patch_beta196.py`. Controles de pagamento por empréstimo
(amortização + "Pagar todos") injetados na home.

## 1.9.5 (build 195)

Patch: `patch_beta195.py`. Updater interno e base de versão sobre o APK
base pré-compilado (`base.part00…07`).
