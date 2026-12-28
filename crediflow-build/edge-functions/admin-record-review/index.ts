import { createClient } from '@supabase/supabase-js';

const out = (body: unknown, status = 200) => new Response(JSON.stringify(body), {
  status,
  headers: { 'content-type': 'application/json; charset=utf-8' },
});

Deno.serve(async (req) => {
  if (req.method !== 'POST') return out({ error: 'method_not_allowed' }, 405);

  const url = Deno.env.get('SUPABASE_URL')!;
  const key = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;
  const service = createClient(url, key, { auth: { persistSession: false, autoRefreshToken: false } });

  const auth = req.headers.get('authorization') || '';
  const token = auth.startsWith('Bearer ') ? auth.slice(7) : '';
  if (!token) return out({ error: 'unauthorized' }, 401);

  const { data: userData } = await service.auth.getUser(token);
  const reviewer = userData.user;
  if (!reviewer || reviewer.app_metadata?.role !== 'admin') return out({ error: 'forbidden' }, 403);

  const body = await req.json().catch(() => null) as any;
  if (!body?.applicationId || !['approved', 'rejected', 'needs_information'].includes(body?.decision)) {
    return out({ error: 'invalid_request' }, 400);
  }

  const { data: app } = await service
    .from('credit_applications')
    .select('id,status,activated_user_id')
    .eq('id', body.applicationId)
    .maybeSingle();

  if (!app) return out({ error: 'application_not_found' }, 404);
  if (app.status === 'cancelled') return out({ error: 'application_closed' }, 409);
  if (['active', 'activation_sent'].includes(app.status) && body.decision !== 'approved') {
    return out({ error: 'application_already_provisioned' }, 409);
  }

  if (body.decision === 'approved') {
    const limit = Number(body.approvedLimit);
    const rate = Number(body.monthlyRate);
    const maxInst = Number(body.maxInstallments);
    const lateDaily = Number(body.lateInterestDailyRate ?? 0);
    const lateFee = Number(body.lateFeeRate ?? 0);

    if (!Number.isFinite(limit) || limit <= 0) return out({ error: 'invalid_approved_limit' }, 400);
    if (!Number.isFinite(rate) || rate < 0) return out({ error: 'invalid_monthly_rate' }, 400);
    if (!Number.isFinite(lateDaily) || lateDaily < 0) return out({ error: 'invalid_late_daily_rate' }, 400);
    if (!Number.isFinite(lateFee) || lateFee < 0) return out({ error: 'invalid_late_fee_rate' }, 400);
    if (!Number.isInteger(maxInst) || maxInst < 1 || maxInst > 60) return out({ error: 'invalid_max_installments' }, 400);

    const { data: openCorrection } = await service
      .from('application_correction_requests')
      .select('id')
      .eq('application_id', app.id)
      .eq('status', 'open')
      .limit(1)
      .maybeSingle();
    if (openCorrection) return out({ error: 'open_correction_exists' }, 409);

    const { data: docs } = await service
      .from('application_documents')
      .select('document_type,side,status')
      .eq('application_id', app.id);
    const good = new Set((docs ?? []).filter((d: any) => d.status !== 'rejected').map((d: any) => `${d.document_type}:${d.side}`));
    const missing: string[] = [];
    if (!good.has('identity:front')) missing.push('identity_front');
    if (!good.has('identity:back')) missing.push('identity_back');
    if (!good.has('payslip:single')) missing.push('payslip');
    if (missing.length) return out({ error: 'required_documents_missing', missing }, 409);
  }

  const review: any = {
    application_id: body.applicationId,
    reviewer_user_id: reviewer.id,
    decision: body.decision,
    notes: String(body.notes ?? '').trim() || null,
  };
  if (body.decision === 'approved') {
    review.approved_limit = Number(body.approvedLimit);
    review.risk_tier = String(body.riskTier ?? '').trim() || null;
    review.monthly_rate = Number(body.monthlyRate);
    review.max_installments = Number(body.maxInstallments);
    review.late_interest_daily_rate = Number(body.lateInterestDailyRate ?? 0);
    review.late_fee_rate = Number(body.lateFeeRate ?? 0);
  }

  const { data: savedReview, error: reviewError } = await service
    .from('credit_reviews')
    .insert(review)
    .select('id')
    .single();
  if (reviewError || !savedReview) return out({ error: 'review_save_failed' }, 500);

  const now = new Date().toISOString();
  const update: any = { updated_at: now, approved_by: reviewer.id };
  if (body.decision === 'approved') {
    update.approved_limit = Number(body.approvedLimit);
    update.approved_risk_tier = String(body.riskTier ?? '').trim() || null;
    update.approved_monthly_rate = Number(body.monthlyRate);
    update.approved_max_installments = Number(body.maxInstallments);
    update.approved_late_interest_daily_rate = Number(body.lateInterestDailyRate ?? 0);
    update.approved_late_fee_rate = Number(body.lateFeeRate ?? 0);
    update.rejection_reason = null;
    if (!['active', 'activation_sent'].includes(app.status)) update.status = 'approved';
    if (!['approved', 'activation_sent', 'active'].includes(app.status)) update.approved_at = now;
  } else if (body.decision === 'rejected') {
    update.status = 'rejected';
    update.rejection_reason = String(body.notes ?? '').trim() || 'Não aprovado na análise manual';
  } else {
    update.status = 'under_review';
  }

  const { error: appUpdateError } = await service
    .from('credit_applications')
    .update(update)
    .eq('id', body.applicationId);
  if (appUpdateError) return out({ error: 'application_update_failed' }, 500);

  let accountTermsUpdated = false;
  if (body.decision === 'approved' && app.activated_user_id) {
    const { data: updatedLimits, error: limitError } = await service
      .from('credit_limits')
      .update({
        limit_amount: Number(body.approvedLimit),
        risk_tier: String(body.riskTier ?? '').trim() || null,
        monthly_rate: Number(body.monthlyRate),
        max_installments: Number(body.maxInstallments),
        late_interest_daily_rate: Number(body.lateInterestDailyRate ?? 0),
        late_fee_rate: Number(body.lateFeeRate ?? 0),
        source_review_id: savedReview.id,
      })
      .eq('user_id', app.activated_user_id)
      .eq('active', true)
      .select('id');
    if (limitError) return out({ error: 'credit_limit_update_failed' }, 500);
    accountTermsUpdated = (updatedLimits ?? []).length > 0;
  }

  const resultingStatus = update.status ?? app.status;
  await service.from('audit_log').insert({
    actor_user_id: reviewer.id,
    action: `manual_review_${body.decision}`,
    entity_type: 'credit_application',
    entity_id: body.applicationId,
    details: {
      source: 'admin_panel',
      automatic_decision: false,
      previous_status: app.status,
      resulting_status: resultingStatus,
      account_terms_updated: accountTermsUpdated,
      late_interest_daily_rate: body.decision === 'approved' ? Number(body.lateInterestDailyRate ?? 0) : undefined,
      late_fee_rate: body.decision === 'approved' ? Number(body.lateFeeRate ?? 0) : undefined,
    },
  });

  return out({ ok: true, status: resultingStatus, accountTermsUpdated });
});
