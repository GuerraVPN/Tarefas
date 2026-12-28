import { createClient } from '@supabase/supabase-js';

const url = Deno.env.get('SUPABASE_URL')!;
const serviceKey = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;
const anonKey = Deno.env.get('SUPABASE_ANON_KEY')!;

const service = createClient(url, serviceKey, { auth: { persistSession: false, autoRefreshToken: false } });
const mailClient = createClient(url, anonKey, { auth: { persistSession: false, autoRefreshToken: false } });

function response(body: unknown, status = 200) {
  return new Response(JSON.stringify(body), { status, headers: { 'content-type': 'application/json; charset=utf-8' } });
}

Deno.serve(async (req) => {
  if (req.method !== 'POST') return response({ error: 'method_not_allowed' }, 405);
  const authHeader = req.headers.get('authorization') || '';
  const token = authHeader.startsWith('Bearer ') ? authHeader.slice(7) : '';
  if (!token) return response({ error: 'unauthorized' }, 401);

  const { data: userData, error: userError } = await service.auth.getUser(token);
  const adminUser = userData.user;
  if (userError || !adminUser || adminUser.app_metadata?.role !== 'admin') {
    return response({ error: 'forbidden' }, 403);
  }

  const body = await req.json().catch(() => null) as { applicationId?: string } | null;
  if (!body?.applicationId) return response({ error: 'application_id_required' }, 400);

  const { data: app, error: appError } = await service
    .from('credit_applications')
    .select('id,status,email,full_name,phone,cpf,approved_limit,approved_risk_tier,approved_monthly_rate,approved_max_installments,approved_late_interest_daily_rate,approved_late_fee_rate,activated_user_id')
    .eq('id', body.applicationId)
    .single();

  if (appError || !app) return response({ error: 'application_not_found' }, 404);
  if (!['approved','activation_sent'].includes(app.status)) return response({ error: 'application_not_approved' }, 409);
  if (app.approved_limit == null) return response({ error: 'approved_limit_missing' }, 409);

  let authUserId = app.activated_user_id as string | null;

  if (!authUserId) {
    const { data: created, error: createError } = await service.auth.admin.createUser({
      email: app.email,
      email_confirm: true,
      user_metadata: { full_name: app.full_name },
      app_metadata: { role: 'client', activation_required: true }
    });
    if (createError || !created.user) {
      console.error('create user', createError);
      return response({ error: 'account_provision_failed' }, 500);
    }
    authUserId = created.user.id;

    const cpf = String(app.cpf || '');
    const { error: profileError } = await service.from('profiles').insert({
      user_id: authUserId,
      full_name: app.full_name,
      email: app.email,
      phone: app.phone,
      cpf_last4: cpf.slice(-4),
      account_status: 'active'
    });
    if (profileError) return response({ error: 'profile_create_failed' }, 500);

    const { error: limitError } = await service.from('credit_limits').insert({
      user_id: authUserId,
      limit_amount: app.approved_limit,
      risk_tier: app.approved_risk_tier,
      monthly_rate: app.approved_monthly_rate,
      max_installments: app.approved_max_installments ?? 1,
      late_interest_daily_rate: app.approved_late_interest_daily_rate ?? 0,
      late_fee_rate: app.approved_late_fee_rate ?? 0,
      active: true
    });
    if (limitError) return response({ error: 'limit_create_failed' }, 500);

    await service.from('credit_applications').update({
      activated_user_id: authUserId,
      updated_at: new Date().toISOString()
    }).eq('id', app.id);
  } else {
    await service.from('credit_limits').update({
      late_interest_daily_rate: app.approved_late_interest_daily_rate ?? 0,
      late_fee_rate: app.approved_late_fee_rate ?? 0
    }).eq('user_id', authUserId).eq('active', true);
  }

  const { error: otpError } = await mailClient.auth.signInWithOtp({
    email: app.email,
    options: { shouldCreateUser: false }
  });
  if (otpError) {
    console.error('otp', otpError);
    return response({ error: 'otp_send_failed', detail: otpError.message }, 502);
  }

  await service.from('credit_applications').update({
    status: 'activation_sent',
    updated_at: new Date().toISOString()
  }).eq('id', app.id);

  await service.from('audit_log').insert({
    actor_user_id: adminUser.id,
    action: 'activation_code_sent',
    entity_type: 'credit_application',
    entity_id: app.id,
    details: { recipient: app.email }
  });

  return response({ ok: true, status: 'activation_sent' });
});