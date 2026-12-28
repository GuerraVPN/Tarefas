import { createClient } from '@supabase/supabase-js';

const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), {
  status,
  headers: { 'content-type': 'application/json; charset=utf-8' },
});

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
  const requestId = String(body?.requestId ?? '').trim();
  const decision = String(body?.decision ?? '').trim();
  const note = String(body?.note ?? '').trim();
  if (!['approved','rejected'].includes(decision)) return json({ error: 'invalid_decision' }, 400);
  if (decision === 'rejected' && note.length < 3) return json({ error: 'rejection_reason_required' }, 400);

  // Item 3 (2.0.1) "Confirmar todos": { requestIds: [...], decision:'approved' }
  // confirma o grupo do mesmo comprovante numa transação só (tudo ou nada)
  // via RPC confirm_early_payments_group. Rejeição continua uma por uma.
  const requestIds = Array.isArray(body?.requestIds)
    ? [...new Set(body.requestIds.map((x: any) => String(x).trim()).filter(Boolean))]
    : [];
  if (requestIds.length > 1 || (requestIds.length === 1 && !requestId)) {
    if (decision !== 'approved') return json({ error: 'group_reject_not_supported' }, 400);
    const { data: groupResult, error: groupError } = await service.rpc('confirm_early_payments_group', {
      p_request_ids: requestIds,
      p_admin_id: admin.id,
      p_note: note || null,
    });
    if (groupError) return json({ error: groupError.message || 'early_payment_group_confirm_failed' }, 409);
    await service.from('audit_log').insert({
      actor_user_id: admin.id,
      action: 'early_payments_group_approved',
      entity_type: 'early_payment_request',
      entity_id: requestIds[0],
      details: { request_ids: requestIds, confirmed_count: groupResult?.confirmedCount ?? requestIds.length, total_received: groupResult?.totalReceived ?? null, note: note || null },
    });
    return json(groupResult ?? { ok: true, confirmedCount: requestIds.length });
  }
  if (!requestId) return json({ error: 'request_id_required' }, 400);

  const { data: requestRow, error: requestError } = await service.from('early_payment_requests')
    .select('id,loan_id,user_id,status,payoff_amount,payment_type,proof_path,proof_filename')
    .eq('id', requestId).maybeSingle();
  if (requestError || !requestRow) return json({ error: 'early_payment_request_not_found' }, 404);
  if (requestRow.status !== 'pending') return json({ error: 'early_payment_request_not_pending' }, 409);

  if (decision === 'rejected') {
    const { error: updateError } = await service.from('early_payment_requests').update({
      status: 'rejected',
      review_note: note,
      reviewed_at: new Date().toISOString(),
      reviewed_by: admin.id,
      updated_at: new Date().toISOString(),
    }).eq('id', requestId).eq('status', 'pending');
    if (updateError) return json({ error: 'early_payment_reject_failed' }, 500);

    await service.from('audit_log').insert({
      actor_user_id: admin.id,
      action: 'early_payment_rejected',
      entity_type: 'early_payment_request',
      entity_id: requestId,
      details: { loan_id: requestRow.loan_id, reason: note, payoff_amount: Number(requestRow.payoff_amount || 0) },
    });
    return json({ ok: true, status: 'rejected', requestId, loanId: requestRow.loan_id, reviewNote: note });
  }

  const { data: result, error: confirmError } = await service.rpc('confirm_early_payment', {
    p_request_id: requestId,
    p_admin_id: admin.id,
    p_note: note || null,
  });
  if (confirmError) return json({ error: confirmError.message || 'early_payment_confirm_failed' }, 409);

  await service.from('audit_log').insert({
    actor_user_id: admin.id,
    action: requestRow.payment_type === 'partial' ? 'partial_payment_approved' : 'early_payment_approved_and_loan_closed',
    entity_type: 'early_payment_request',
    entity_id: requestId,
    details: { loan_id: requestRow.loan_id, payoff_amount: Number(requestRow.payoff_amount || 0), payment_type: requestRow.payment_type || 'full', note: note || null },
  });

  return json(result ?? { ok: true, status: 'approved', requestId, loanId: requestRow.loan_id });
});
