import { createClient } from '@supabase/supabase-js';

const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), {
  status,
  headers: { 'content-type': 'application/json; charset=utf-8' },
});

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

  const { data: rows, error } = await service.from('early_payment_requests')
    .select('id,loan_id,user_id,payoff_amount,payment_type,pix_key_type,pix_key_value,proof_path,proof_filename,proof_mime_type,status,review_note,submitted_at,reviewed_at,reviewed_by')
    .order('submitted_at', { ascending: false }).limit(100);
  if (error) return json({ error: 'early_payment_list_failed' }, 500);

  const items: any[] = [];
  for (const row of rows ?? []) {
    const [profileResult, loanResult, signedResult] = await Promise.all([
      service.from('profiles').select('full_name,email,phone').eq('user_id', row.user_id).maybeSingle(),
      service.from('loans').select('id,principal,total_amount,status,first_due_date,settlement_amount,settlement_type,closed_at').eq('id', row.loan_id).maybeSingle(),
      service.storage.from('crediflow-payment-proofs').createSignedUrl(row.proof_path, 3600),
    ]);
    items.push({
      ...row,
      payoff_amount: Number(row.payoff_amount || 0),
      profile: profileResult.data ?? null,
      loan: loanResult.data ?? null,
      proofUrl: signedResult.data?.signedUrl ?? null,
    });
  }

  const pendingCount = (rows ?? []).filter((x: any) => x.status === 'pending').length;
  return json({ ok: true, pendingCount, items });
});
