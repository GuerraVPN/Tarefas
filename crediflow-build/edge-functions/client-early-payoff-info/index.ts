import { createClient } from '@supabase/supabase-js';

const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), {
  status,
  headers: { 'content-type': 'application/json; charset=utf-8' },
});
const round = (n: number) => Math.round((n + Number.EPSILON) * 100) / 100;
const TZ = 'America/Sao_Paulo';
const DAY_MS = 86400000;

const dateKey = (value: Date) => {
  const parts = new Intl.DateTimeFormat('en-CA', {
    timeZone: TZ,
    year: 'numeric', month: '2-digit', day: '2-digit',
  }).formatToParts(value);
  const pick = (type: string) => parts.find((p) => p.type === type)?.value || '';
  return `${pick('year')}-${pick('month')}-${pick('day')}`;
};
const daysBetween = (start: string, end: string) => Math.max(0, Math.floor((Date.parse(`${end}T00:00:00Z`) - Date.parse(`${start}T00:00:00Z`)) / DAY_MS));

// Fórmula única de quitação antecipada (1.9.14, aprovada por Yuri):
//   valor_quitar_hoje = principal + taxa_excesso_integral
//                     + juros proporcionais aos dias corridos − já pago
// Nunca acima do saldo contratual restante (total − já pago) e nunca com a
// taxa duplicada. Antes: (total − pago) + feeDue somava a taxa de novo e não
// descontava os juros dos dias restantes (ex.: total 174,79 → quote 181,10).
// Exemplo: principal 157,69 + taxa 6,31 + juros 10,79×2/9 (2,40) = 166,40.
const calculatePayoff = (loan: any, items: any[]) => {
  const totalAmount = Math.max(0, Number(loan.total_amount || 0));
  let amountPaid = 0;
  let totalFees = 0;
  let principalSum = 0;
  let interestSum = 0;
  let dueDate: string | null = null;
  for (const it of items) {
    const amountDue = Math.max(0, Number(it.amount_due || 0));
    const recordedPaid = Math.max(0, Number(it.amount_paid || 0));
    amountPaid += it.status === 'paid' ? Math.max(recordedPaid, amountDue) : recordedPaid;
    totalFees += Math.max(0, Number(it.fee_amount || 0));
    principalSum += Math.max(0, Number(it.principal_amount || 0));
    interestSum += Math.max(0, Number(it.interest_amount || 0));
    const d = String(it.due_date || '').slice(0, 10);
    if (d && (!dueDate || d > dueDate)) dueDate = d;
  }
  const principal = principalSum > 0 ? principalSum : Math.max(0, Number(loan.principal || 0));
  const totalInterest = interestSum > 0 ? interestSum : Math.max(0, Number(loan.interest_amount || 0));
  if (!dueDate) dueDate = String(loan.first_due_date || '').slice(0, 10) || null;
  const startAt = loan.disbursed_at || loan.approved_at || loan.created_at;
  const startDate = startAt ? dateKey(new Date(startAt)) : dateKey(new Date());
  const payoffDate = dateKey(new Date());
  const elapsedDays = daysBetween(startDate, payoffDate);
  const termDays = dueDate ? daysBetween(startDate, dueDate) : 0;
  const accruedDays = termDays > 0 ? Math.min(elapsedDays, termDays) : elapsedDays;
  const accruedInterest = termDays > 0 ? totalInterest * accruedDays / termDays : totalInterest;
  const remainingContractualBalance = Math.max(0, totalAmount - amountPaid);
  const raw = principal + totalFees + accruedInterest - amountPaid;
  const payoffAmount = round(Math.min(remainingContractualBalance, Math.max(0, raw)));
  return {
    payoffAmount,
    principal: round(principal),
    feeDue: round(Math.max(0, totalFees - Math.min(amountPaid, totalFees))),
    totalFees: round(totalFees),
    totalInterest: round(totalInterest),
    accruedInterest: round(accruedInterest),
    interestDiscount: round(Math.max(0, totalInterest - accruedInterest)),
    remainingContractualBalance: round(remainingContractualBalance),
    totalAmount: round(totalAmount),
    amountPaid: round(amountPaid),
    elapsedDays,
    termDays,
    payoffDate,
    startDate,
    dueDate,
  };
};

Deno.serve(async (req) => {
  if (req.method !== 'GET') return json({ error: 'method_not_allowed' }, 405);
  const url = Deno.env.get('SUPABASE_URL')!;
  const key = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;
  const service = createClient(url, key, { auth: { persistSession: false, autoRefreshToken: false } });

  const auth = req.headers.get('authorization') || '';
  const token = auth.startsWith('Bearer ') ? auth.slice(7) : '';
  if (!token) return json({ error: 'unauthorized' }, 401);
  const { data: userData } = await service.auth.getUser(token);
  const user = userData.user;
  if (!user || user.app_metadata?.role !== 'client') return json({ error: 'forbidden' }, 403);

  const requestUrl = new URL(req.url);
  // 1.9.14 "Pagar todos": loanId pode vir como lista separada por vírgula;
  // a resposta agregada tem o mesmo formato da individual (payoffAmount é a
  // soma das quitações de hoje), para a mesma tela renderizar um Pix só.
  const loanIds = String(requestUrl.searchParams.get('loanId') || '')
    .split(',').map((s) => s.trim()).filter(Boolean);
  if (!loanIds.length) return json({ error: 'loan_id_required' }, 400);

  const { data: loans, error: loanError } = await service.from('loans')
    .select('id,user_id,principal,total_amount,interest_amount,monthly_interest_rate,status,first_due_date,settlement_amount,settlement_type,closed_at,disbursed_at,approved_at,created_at')
    .in('id', loanIds).eq('user_id', user.id);
  if (loanError || !loans || loans.length !== loanIds.length) return json({ error: 'loan_not_found' }, 404);
  const byId = new Map(loans.map((l: any) => [l.id, l]));
  const ordered = loanIds.map((id) => byId.get(id));

  const { data: installments } = await service.from('installments')
    .select('id,loan_id,installment_number,due_date,principal_amount,interest_amount,fee_amount,amount_due,amount_paid,status')
    .in('loan_id', loanIds).order('installment_number', { ascending: true });
  const itemsByLoan = new Map<string, any[]>();
  for (const it of installments ?? []) {
    const list = itemsByLoan.get(it.loan_id) ?? [];
    list.push(it);
    itemsByLoan.set(it.loan_id, list);
  }

  const { data: paymentSettings } = await service.from('payment_settings')
    .select('pix_key_type,pix_key_value,pix_receiver_name,pix_receiver_city')
    .eq('id', true).maybeSingle();

  const calcs = ordered.map((loan: any) => ({ loan, calc: calculatePayoff(loan, itemsByLoan.get(loan.id) ?? []) }));
  const eligible = ordered.every((loan: any) => ['active', 'late'].includes(String(loan.status)));
  const payoffAmount = round(calcs.reduce((sum, c) => sum + c.calc.payoffAmount, 0));
  const first = ordered[0];

  let latestRequest = null;
  if (loanIds.length === 1) {
    const { data } = await service.from('early_payment_requests')
      .select('id,status,payoff_amount,payment_type,review_note,proof_filename,submitted_at,reviewed_at')
      .eq('loan_id', loanIds[0]).eq('user_id', user.id)
      .order('submitted_at', { ascending: false }).limit(1).maybeSingle();
    latestRequest = data;
  }

  return json({
    ok: true,
    loan: {
      id: loanIds.join(','),
      status: first.status,
      principal: round(ordered.reduce((s: number, l: any) => s + Number(l.principal || 0), 0)),
      totalAmount: round(ordered.reduce((s: number, l: any) => s + Number(l.total_amount || 0), 0)),
      firstDueDate: ordered.map((l: any) => l.first_due_date).filter(Boolean).sort()[0] ?? null,
      settlementAmount: loanIds.length === 1 && first.settlement_amount != null ? Number(first.settlement_amount) : null,
      settlementType: loanIds.length === 1 ? first.settlement_type : null,
      closedAt: loanIds.length === 1 ? first.closed_at : null,
    },
    loanCount: loanIds.length,
    eligible,
    payoffAmount,
    payoffRule: 'principal_plus_full_fee_plus_accrued_interest',
    payoffBreakdown: loanIds.length === 1 ? calcs[0].calc : calcs.map((c) => ({ loanId: c.loan.id, ...c.calc })),
    pix: paymentSettings ? {
      keyType: paymentSettings.pix_key_type,
      keyValue: paymentSettings.pix_key_value,
      receiverName: paymentSettings.pix_receiver_name,
      receiverCity: paymentSettings.pix_receiver_city,
    } : null,
    latestRequest: latestRequest ? {
      id: latestRequest.id,
      status: latestRequest.status,
      payoffAmount: Number(latestRequest.payoff_amount || 0),
      paymentType: latestRequest.payment_type || 'full',
      reviewNote: latestRequest.review_note,
      proofFilename: latestRequest.proof_filename,
      submittedAt: latestRequest.submitted_at,
      reviewedAt: latestRequest.reviewed_at,
    } : null,
  });
});
