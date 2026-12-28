import { createClient } from '@supabase/supabase-js';
const json=(b:unknown,s=200)=>new Response(JSON.stringify(b),{status:s,headers:{'content-type':'application/json; charset=utf-8'}});
const hash=async(v:string)=>Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',new TextEncoder().encode(v)))).map(x=>x.toString(16).padStart(2,'0')).join('');
Deno.serve(async(req)=>{
 if(req.method!=='POST')return json({error:'method_not_allowed'},405);
 const url=Deno.env.get('SUPABASE_URL')!, key=Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;
 const s=createClient(url,key,{auth:{persistSession:false,autoRefreshToken:false}});
 const h=req.headers.get('authorization')||'', token=h.startsWith('Bearer ')?h.slice(7):'';
 if(!token)return json({error:'unauthorized'},401);
 const {data:u}=await s.auth.getUser(token); const admin=u.user;
 if(!admin||admin.app_metadata?.role!=='admin')return json({error:'forbidden'},403);
 const body=await req.json().catch(()=>null) as any; const id=String(body?.applicationId??'');
 if(!id)return json({error:'application_id_required'},400);
 const {data:app,error:e}=await s.from('credit_applications').select('*').eq('id',id).maybeSingle();
 if(e||!app)return json({error:'application_not_found'},404);
 if(!['approved','activation_sent'].includes(app.status))return json({error:'application_not_approved'},409);
 if(app.approved_limit==null)return json({error:'approved_limit_missing'},409);
 let uid=app.activated_user_id as string|null;
 if(!uid){
   const {data:c,error:ce}=await s.auth.admin.createUser({email:app.email,email_confirm:true,user_metadata:{full_name:app.full_name},app_metadata:{role:'client',activation_required:true}});
   if(ce||!c.user)return json({error:'account_provision_failed',detail:ce?.message},500);
   uid=c.user.id;
   const cpf=String(app.cpf||'');
   await s.from('profiles').upsert({user_id:uid,full_name:app.full_name,email:app.email,phone:app.phone,cpf_last4:cpf.slice(-4),account_status:'active'},{onConflict:'user_id'});
   const {data:existing}=await s.from('credit_limits').select('id').eq('user_id',uid).eq('active',true).maybeSingle();
   if(!existing)await s.from('credit_limits').insert({user_id:uid,limit_amount:app.approved_limit,risk_tier:app.approved_risk_tier,monthly_rate:app.approved_monthly_rate,max_installments:app.approved_max_installments??1,active:true});
   await s.from('credit_applications').update({activated_user_id:uid}).eq('id',id);
 }
 const bytes=new Uint32Array(1);crypto.getRandomValues(bytes);const code=String((bytes[0]%900000)+100000);
 const expires=new Date(Date.now()+15*60*1000).toISOString();
 await s.from('activation_codes').update({used_at:new Date().toISOString()}).eq('application_id',id).is('used_at',null);
 await s.from('activation_codes').insert({application_id:id,code_hash:await hash(code),expires_at:expires,created_by:admin.id});
 await s.from('credit_applications').update({status:'activation_sent',updated_at:new Date().toISOString()}).eq('id',id);
 await s.from('audit_log').insert({actor_user_id:admin.id,action:'manual_activation_code_generated',entity_type:'credit_application',entity_id:id,details:{recipient:app.email,expires_at:expires}});
 return json({ok:true,email:app.email,code,expiresAt:expires});
});