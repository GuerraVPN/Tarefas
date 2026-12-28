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
  if (req.method !== 'POST') return json({ error: 'method_not_allowed' }, 405);
  const url = Deno.env.get('SUPABASE_URL')!;
  const key = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;
  const service = createClient(url, key, { auth: { persistSession: false, autoRefreshToken: false } });

  const auth = req.headers.get('authorization') || '';
  const token = auth.startsWith('Bearer ') ? auth.slice(7) : '';
  if (!token) return json({ error: 'unauthorized' }, 401);
  const { data: userData } = await service.auth.getUser(token);
  const user = userData.user;
  if (!user || user.app_metadata?.role !== 'client') return json({ error: 'forbidden' }, 403);

  const body = await req.json().catch(() => null) as any;
  // 1.9.14 "Pagar todos": loanIds (array) ou loanId com vírgulas = um Pix e
  // um comprovante só quitando todos; gera uma solicitação por empréstimo
  // vinculada ao mesmo proof_path, sem mudar a confirmação no admin.
  const loanIdsRaw = Array.isArray(body?.loanIds) ? body.loanIds : String(body?.loanId ?? '').split(',');
  const loanIds = [...new Set(loanIdsRaw.map((x: any) => String(x).trim()).filter(Boolean))];
  const loanId = loanIds[0] ?? '';
  const fileName = String(body?.fileName ?? 'comprovante').trim().slice(0, 180);
  const mimeType = String(body?.mimeType ?? '').trim().toLowerCase();
  const base64 = String(body?.base64 ?? '').trim();
  const requestedAmountRaw = body?.amount;
  const requestedAmountNum = requestedAmountRaw == null ? null : Number(requestedAmountRaw);
  const requestedAmount = requestedAmountNum == null || requestedAmountNum <= 0 ? null : requestedAmountNum;
  if (!loanIds.length) return json({ error: 'loan_id_required' }, 400);
  if (!base64) return json({ error: 'proof_required' }, 400);
  if (requestedAmount !== null && (!Number.isFinite(requestedAmount) || requestedAmount <= 0)) return json({ error: 'payment_amount_invalid' }, 400);
  const allowed: Record<string,string> = { 'application/pdf': 'pdf', 'image/jpeg': 'jpg', 'image/png': 'png', 'image/webp': 'webp' };
  const ext = allowed[mimeType];
  if (!ext) return json({ error: 'unsupported_proof_type' }, 400);

  const { data: loans, error: loanError } = await service.from('loans')
    .select('id,user_id,principal,total_amount,interest_amount,monthly_interest_rate,status,first_due_date,disbursed_at,approved_at,created_at')
    .in('id', loanIds).eq('user_id', user.id);
  if (loanError || !loans || loans.length !== loanIds.length) return json({ error: 'loan_not_found' }, 404);
  if (loans.some((l: any) => !['active','late'].includes(String(l.status)))) return json({ error: 'loan_not_payoff_eligible' }, 409);
  if (loanIds.length > 1 && requestedAmount !== null) return json({ error: 'partial_not_supported_for_multiple_loans' }, 400);

  const { data: pending } = await service.from('early_payment_requests')
    .select('id,loan_id').in('loan_id', loanIds).eq('status', 'pending').limit(1).maybeSingle();
  if (pending) return json({ error: 'early_payment_already_pending', loanId: pending.loan_id }, 409);

  const { data: installments } = await service.from('installments')
    .select('loan_id,due_date,principal_amount,interest_amount,fee_amount,amount_due,amount_paid,status')
    .in('loan_id', loanIds).order('installment_number', { ascending: true });
  const itemsByLoan = new Map<string, any[]>();
  for (const it of installments ?? []) {
    const list = itemsByLoan.get(it.loan_id) ?? [];
    list.push(it);
    itemsByLoan.set(it.loan_id, list);
  }
  const byId = new Map(loans.map((l: any) => [l.id, l]));
  const calcs = loanIds.map((id) => ({ loanId: id, calc: calculatePayoff(byId.get(id), itemsByLoan.get(id) ?? []) }));
  const totalPayoff = round(calcs.reduce((sum, c) => sum + c.calc.payoffAmount, 0));
  if (totalPayoff <= 0) return json({ error: 'nothing_to_pay' }, 409);
  const paymentAmount = requestedAmount === null ? totalPayoff : round(requestedAmount);
  if (paymentAmount > totalPayoff + 0.01) return json({ error: 'payment_amount_exceeds_payoff', payoffAmount: totalPayoff }, 409);
  const paymentType = paymentAmount + 0.01 >= totalPayoff ? 'full' : 'partial';
  const calc = calcs[0].calc;

  const { data: paymentSettings } = await service.from('payment_settings')
    .select('pix_key_type,pix_key_value').eq('id', true).maybeSingle();
  if (!paymentSettings?.pix_key_value) return json({ error: 'repayment_pix_not_configured' }, 409);

  let bytes: Uint8Array;
  try {
    const binary = atob(base64);
    if (binary.length > 10 * 1024 * 1024) return json({ error: 'proof_too_large' }, 413);
    bytes = Uint8Array.from(binary, (c) => c.charCodeAt(0));
  } catch {
    return json({ error: 'invalid_proof_base64' }, 400);
  }
  if (bytes.length === 0) return json({ error: 'proof_required' }, 400);

  const path = `${user.id}/${loanIds.length > 1 ? 'pay-all' : loanId}/${crypto.randomUUID()}.${ext}`;
  const upload = await service.storage.from('crediflow-payment-proofs').upload(path, bytes, {
    contentType: mimeType,
    upsert: false,
  });
  if (upload.error) return json({ error: 'proof_upload_failed' }, 500);

  const rowsToInsert = calcs.map((c) => ({
    loan_id: c.loanId,
    user_id: user.id,
    payoff_amount: loanIds.length === 1 ? paymentAmount : c.calc.payoffAmount,
    payment_type: loanIds.length === 1 ? paymentType : 'full',
    pix_key_type: paymentSettings.pix_key_type || 'random',
    pix_key_value: paymentSettings.pix_key_value,
    proof_path: path,
    proof_filename: fileName || `comprovante.${ext}`,
    proof_mime_type: mimeType,
    status: 'pending',
  }));
  const { data: rows, error: insertError } = await service.from('early_payment_requests')
    .insert(rowsToInsert).select('id,loan_id,status,submitted_at,payoff_amount,payment_type');

  if (insertError || !rows || rows.length !== rowsToInsert.length) {
    await service.storage.from('crediflow-payment-proofs').remove([path]);
    return json({ error: 'early_payment_request_create_failed' }, 500);
  }
  const row = rows[0];

  await service.from('audit_log').insert({
    actor_user_id: user.id,
    action: 'early_payment_proof_submitted',
    entity_type: 'early_payment_request',
    entity_id: row.id,
    details: {
      loan_id: loanId,
      payoff_amount: paymentAmount,
      payment_type: paymentType,
      payoff_rule: 'principal_plus_full_fee_plus_accrued_interest',
      loan_ids: loanIds,
      request_ids: rows.map((r: any) => r.id),
      elapsed_days: calc.elapsedDays,
      amount_paid: calc.amountPaid,
      remaining_contractual_balance: calc.remainingContractualBalance,
      proof_filename: fileName,
      mime_type: mimeType,
    },
  });

  return json({
    ok: true,
    requestId: row.id,
    status: row.status,
    submittedAt: row.submitted_at,
    payoffAmount: paymentAmount,
    paymentType,
    loanCount: loanIds.length,
    requests: rows.map((r: any) => ({ requestId: r.id, loanId: r.loan_id, payoffAmount: Number(r.payoff_amount), paymentType: r.payment_type })),
    payoffRule: 'principal_plus_full_fee_plus_accrued_interest',
    payoffBreakdown: loanIds.length === 1 ? calc : calcs.map((c) => ({ loanId: c.loanId, ...c.calc })),
  });
});
