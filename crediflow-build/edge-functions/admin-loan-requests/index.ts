import { createClient } from '@supabase/supabase-js';

const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), {
  status,
  headers: { 'content-type': 'application/json; charset=utf-8' },
});

const requestedAtPtBr = (value: unknown) => {
  if (!value) return '—';
  const d = new Date(String(value));
  if (Number.isNaN(d.getTime())) return String(value);
  const parts = new Intl.DateTimeFormat('pt-BR', {
    timeZone: 'America/Sao_Paulo',
    day: '2-digit', month: '2-digit', year: 'numeric',
    hour: '2-digit', minute: '2-digit', hour12: false,
  }).formatToParts(d);
  const get = (t: string) => parts.find((p) => p.type === t)?.value || '';
  return `${get('day')}/${get('month')}/${get('year')} ${get('hour')}:${get('minute')}`;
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
  const admin = userData.user;
  if (!admin || admin.app_metadata?.role !== 'admin') return json({ error: 'forbidden' }, 403);

  const [{ data: loans, error }, pendingCount, activeLoanCount, activeAccountCount, reviewCount] = await Promise.all([
    service.from('loans').select(
      'id,user_id,principal,interest_amount,total_amount,monthly_interest_rate,installments_count,first_due_date,late_interest_daily_rate,late_fee_rate,status,repayment_method,requested_at,approved_at,disbursed_at,disbursement_note,pix_key_id,contract_id'
    ).order('requested_at', { ascending: false }).limit(100),
    service.from('loans').select('id', { count: 'exact', head: true }).eq('status', 'requested'),
    service.from('loans').select('id', { count: 'exact', head: true }).in('status', ['active', 'late']),
    service.from('profiles').select('user_id', { count: 'exact', head: true }).eq('account_status', 'active'),
    service.from('credit_applications').select('id', { count: 'exact', head: true }).in('status', ['under_review', 'correction_required']),
  ]);

  if (error) return json({ error: 'loan_list_failed' }, 500);

  const items: any[] = [];
  for (const loan of loans ?? []) {
    const [profileResult, pixResult, contractResult, installmentsResult] = await Promise.all([
      service.from('profiles').select('full_name,email,phone').eq('user_id', loan.user_id).maybeSingle(),
      loan.pix_key_id
        ? service.from('user_pix_keys').select('key_type,key_masked,key_value,verified,holder_name,institution_name').eq('id', loan.pix_key_id).maybeSingle()
        : Promise.resolve({ data: null }),
      loan.contract_id
        ? service.from('contracts').select('contract_number,reading_choice,version').eq('id', loan.contract_id).maybeSingle()
        : Promise.resolve({ data: null }),
      service.from('installments').select('installment_number,due_date,amount_due,amount_paid,status').eq('loan_id', loan.id).order('installment_number', { ascending: true }),
    ]);

    const requestedText = requestedAtPtBr(loan.requested_at);
    const originalContract = contractResult.data?.contract_number ? String(contractResult.data.contract_number) : '';
    const contractForUi = {
      ...(contractResult.data ?? {}),
      contract_number: originalContract ? `${requestedText} · ${originalContract}` : requestedText,
    };

    items.push({
      ...loan,
      profile: profileResult.data ?? null,
      pix: pixResult.data ?? null,
      contract: contractForUi,
      installments: installmentsResult.data ?? [],
    });
  }

  return json({
    summary: {
      pendingLoanRequests: pendingCount.count ?? 0,
      activeLoans: activeLoanCount.count ?? 0,
      activeAccounts: activeAccountCount.count ?? 0,
      applicationsUnderReview: reviewCount.count ?? 0,
    },
    items,
  });
});
