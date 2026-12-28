import { createClient } from '@supabase/supabase-js';

// Item 5 da auditoria ADM (2.0.1): resumo financeiro do painel calculado no
// servidor, sem o app baixar listas. Mesmo padrão de autenticação das outras
// funções admin: JWT + app_metadata.role = 'admin' (verify_jwt=true).
// GET /functions/v1/admin-summary  (Authorization: Bearer <jwt do admin>)
// Revisão de capital (2.0.1): + dueToday/dueTomorrow (subconjuntos de
// dueNext7Days, que segue hoje..+7) e capitalTotal/committedLimits/
// availableForLimits (mesma definição da RPC admin_capital_status;
// capitalTotal/availableForLimits null se capital não definido).
const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), {
  status,
  headers: { 'content-type': 'application/json; charset=utf-8' },
});
const round = (n: number) => Math.round((n + Number.EPSILON) * 100) / 100;
const TZ = 'America/Sao_Paulo';

const dateKey = (value: Date) => {
  const parts = new Intl.DateTimeFormat('en-CA', {
    timeZone: TZ, year: 'numeric', month: '2-digit', day: '2-digit',
  }).formatToParts(value);
  const pick = (type: string) => parts.find((p) => p.type === type)?.value || '';
  return `${pick('year')}-${pick('month')}-${pick('day')}`;
};
const addDays = (key: string, days: number) => {
  const d = new Date(`${key}T00:00:00Z`);
  d.setUTCDate(d.getUTCDate() + days);
  return d.toISOString().slice(0, 10);
};

Deno.serve(async (req) => {
  if (!['GET', 'POST'].includes(req.method)) return json({ error: 'method_not_allowed' }, 405);
  const url = Deno.env.get('SUPABASE_URL')!;
  const key = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;
  const service = createClient(url, key, { auth: { persistSession: false, autoRefreshToken: false } });

  const auth = req.headers.get('authorization') || '';
  const token = auth.startsWith('Bearer ') ? auth.slice(7) : '';
  if (!token) return json({ error: 'unauthorized' }, 401);
  const { data: userData } = await service.auth.getUser(token);
  const admin = userData.user;
  if (!admin || admin.app_metadata?.role !== 'admin') return json({ error: 'forbidden' }, 403);

  const today = dateKey(new Date());
  const tomorrow = addDays(today, 1);
  const in7Days = addDays(today, 7);
  const monthStart = `${today.slice(0, 8)}01T00:00:00-03:00`;

  const { data: loans, error: loansError } = await service.from('loans')
    .select('id,status').in('status', ['active', 'late']);
  if (loansError) return json({ error: 'admin_summary_failed' }, 500);
  const loanIds = (loans ?? []).map((l: any) => l.id);

  let receivable = 0, dueNext7 = 0, dueNext7Count = 0, overdue = 0, overdueCount = 0;
  let dueToday = 0, dueTodayCount = 0, dueTomorrow = 0, dueTomorrowCount = 0;
  if (loanIds.length) {
    // Pagina para não depender de limit fixo conforme a base cresce.
    for (let from = 0; ; from += 1000) {
      const { data: items, error } = await service.from('installments')
        .select('due_date,amount_due,amount_paid,status')
        .in('loan_id', loanIds).neq('status', 'paid')
        .range(from, from + 999);
      if (error) return json({ error: 'admin_summary_failed' }, 500);
      for (const it of items ?? []) {
        const remaining = Math.max(0, Number(it.amount_due || 0) - Number(it.amount_paid || 0));
        if (remaining <= 0) continue;
        receivable += remaining;
        const due = String(it.due_date || '').slice(0, 10);
        if (due && due < today) { overdue += remaining; overdueCount++; }
        else if (due && due <= in7Days) { dueNext7 += remaining; dueNext7Count++; }
        if (due === today) { dueToday += remaining; dueTodayCount++; }
        else if (due === tomorrow) { dueTomorrow += remaining; dueTomorrowCount++; }
      }
      if (!items || items.length < 1000) break;
    }
  }

  // Recebido no mês: ledger inflow confirmado (parcial e, desde a 2.0.1,
  // também a quitação integral).
  let receivedThisMonth = 0;
  for (let from = 0; ; from += 1000) {
    const { data: entries, error } = await service.from('ledger_entries')
      .select('amount').eq('direction', 'inflow').eq('status', 'confirmed')
      .gte('created_at', monthStart).range(from, from + 999);
    if (error) return json({ error: 'admin_summary_failed' }, 500);
    for (const e of entries ?? []) receivedThisMonth += Number(e.amount || 0);
    if (!entries || entries.length < 1000) break;
  }

  const { data: pending, error: pendingError } = await service.from('early_payment_requests')
    .select('payoff_amount').eq('status', 'pending');
  if (pendingError) return json({ error: 'admin_summary_failed' }, 500);

  // Capital total x limites ativos comprometidos (revisão de capital 2.0.1).
  const { data: config, error: configError } = await service.from('app_config')
    .select('capital_total').eq('id', true).maybeSingle();
  if (configError) return json({ error: 'admin_summary_failed' }, 500);
  const capitalTotal = config?.capital_total == null ? null : Number(config.capital_total);

  let committedLimits = 0;
  for (let from = 0; ; from += 1000) {
    const { data: limits, error } = await service.from('credit_limits')
      .select('limit_amount').eq('active', true).range(from, from + 999);
    if (error) return json({ error: 'admin_summary_failed' }, 500);
    for (const l of limits ?? []) committedLimits += Number(l.limit_amount || 0);
    if (!limits || limits.length < 1000) break;
  }

  return json({
    ok: true,
    timezone: TZ,
    date: today,
    activeLoans: loanIds.length,
    receivableAmount: round(receivable),
    dueNext7DaysAmount: round(dueNext7),
    dueNext7DaysCount: dueNext7Count,
    dueTodayAmount: round(dueToday),
    dueTodayCount,
    dueTomorrowAmount: round(dueTomorrow),
    dueTomorrowCount,
    capitalTotal: capitalTotal == null ? null : round(capitalTotal),
    committedLimits: round(committedLimits),
    availableForLimits: capitalTotal == null ? null : round(capitalTotal - committedLimits),
    overdueAmount: round(overdue),
    overdueCount,
    receivedThisMonthAmount: round(receivedThisMonth),
    pendingProofs: {
      count: (pending ?? []).length,
      amount: round((pending ?? []).reduce((s: number, r: any) => s + Number(r.payoff_amount || 0), 0)),
    },
  });
});
