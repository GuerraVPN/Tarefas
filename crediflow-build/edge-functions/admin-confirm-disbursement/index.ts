import { createClient } from '@supabase/supabase-js';

const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), {
  status,
  headers: { 'content-type': 'application/json; charset=utf-8' },
});
const round = (n: number) => Math.round((n + Number.EPSILON) * 100) / 100;

const addMonthsClamped = (isoDate: string, monthsToAdd: number) => {
  const base = new Date(`${isoDate}T00:00:00Z`);
  const targetMonth = base.getUTCMonth() + monthsToAdd;
  const targetYear = base.getUTCFullYear() + Math.floor(targetMonth / 12);
  const normalizedMonth = ((targetMonth % 12) + 12) % 12;
  const lastDay = new Date(Date.UTC(targetYear, normalizedMonth + 1, 0)).getUTCDate();
  const day = Math.min(base.getUTCDate(), lastDay);
  return new Date(Date.UTC(targetYear, normalizedMonth, day)).toISOString().slice(0, 10);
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
  const admin = userData.user;
  if (!admin || admin.app_metadata?.role !== 'admin') return json({ error: 'forbidden' }, 403);

  const body = await req.json().catch(() => null) as any;
  const loanId = String(body?.loanId ?? '').trim();
  const note = String(body?.note ?? '').trim();
  if (!loanId) return json({ error: 'loan_id_required' }, 400);

  const { data: loan, error: loanError } = await service.from('loans').select(
    'id,user_id,principal,interest_amount,total_amount,monthly_interest_rate,installments_count,first_due_date,late_interest_daily_rate,late_fee_rate,status,repayment_method'
  ).eq('id', loanId).maybeSingle();

  if (loanError || !loan) return json({ error: 'loan_not_found' }, 404);
  if (loan.status !== 'requested') return json({ error: 'invalid_loan_state', status: loan.status }, 409);
  if (loan.repayment_method !== 'pix') return json({ error: 'repayment_method_not_ready' }, 409);

  const now = new Date();
  const fallbackFirstDue = addMonthsClamped(now.toISOString().slice(0, 10), 1);
  const firstDueDate = loan.first_due_date || fallbackFirstDue;
  const count = Number(loan.installments_count);
  const total = Number(loan.total_amount);
  const principal = Number(loan.principal);

  const existing = await service.from('installments').select('id').eq('loan_id', loanId).limit(1);
  if ((existing.data ?? []).length > 0) return json({ error: 'installments_already_exist' }, 409);

  const baseAmountDue = round(total / count);
  const basePrincipal = round(principal / count);
  const rows = [] as any[];
  let principalAccum = 0;
  let totalAccum = 0;

  for (let i = 1; i <= count; i++) {
    const isLast = i === count;
    const principalAmount = isLast ? round(principal - principalAccum) : basePrincipal;
    const amountDue = isLast ? round(total - totalAccum) : baseAmountDue;
    const interestAmount = round(Math.max(0, amountDue - principalAmount));
    rows.push({
      loan_id: loanId,
      installment_number: i,
      due_date: addMonthsClamped(firstDueDate, i - 1),
      principal_amount: principalAmount,
      interest_amount: interestAmount,
      fee_amount: 0,
      amount_due: amountDue,
      status: 'pending',
    });
    principalAccum = round(principalAccum + principalAmount);
    totalAccum = round(totalAccum + amountDue);
  }

  const { error: insertError } = await service.from('installments').insert(rows);
  if (insertError) return json({ error: 'installments_create_failed' }, 500);

  const { error: updateError } = await service.from('loans').update({
    status: 'active',
    approved_at: now.toISOString(),
    disbursed_at: now.toISOString(),
    first_due_date: firstDueDate,
    disbursement_note: note || 'Pix enviado manualmente pelo Admin',
    disbursement_confirmed_by: admin.id,
  }).eq('id', loanId).eq('status', 'requested');

  if (updateError) {
    await service.from('installments').delete().eq('loan_id', loanId);
    return json({ error: 'loan_update_failed' }, 500);
  }

  await service.from('audit_log').insert({
    actor_user_id: admin.id,
    action: 'manual_pix_disbursement_confirmed',
    entity_type: 'loan',
    entity_id: loanId,
    details: {
      note: note || null,
      first_due_date: firstDueDate,
      late_interest_daily_rate: Number(loan.late_interest_daily_rate || 0),
      late_fee_rate: Number(loan.late_fee_rate || 0),
    },
  });

  return json({
    ok: true,
    status: 'active',
    disbursedAt: now.toISOString(),
    firstDueDate,
    installments: count,
  });
});
