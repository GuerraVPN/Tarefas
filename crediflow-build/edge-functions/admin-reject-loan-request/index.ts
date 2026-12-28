import { createClient } from '@supabase/supabase-js';
const json=(b:unknown,s=200)=>new Response(JSON.stringify(b),{status:s,headers:{'content-type':'application/json; charset=utf-8'}});
Deno.serve(async(req)=>{
 if(req.method!=='POST')return json({error:'method_not_allowed'},405);
 const url=Deno.env.get('SUPABASE_URL')!,key=Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;const s=createClient(url,key,{auth:{persistSession:false,autoRefreshToken:false}});
 const h=req.headers.get('authorization')||'',token=h.startsWith('Bearer ')?h.slice(7):'';if(!token)return json({error:'unauthorized'},401);
 const {data:u}=await s.auth.getUser(token);const admin=u.user;if(!admin||admin.app_metadata?.role!=='admin')return json({error:'forbidden'},403);
 const b=await req.json().catch(()=>null) as any;const loanId=String(b?.loanId??'').trim(),note=String(b?.note??'').trim();if(!loanId)return json({error:'loan_id_required'},400);
 const {data:l}=await s.from('loans').select('id,status').eq('id',loanId).maybeSingle();if(!l)return json({error:'loan_not_found'},404);if(l.status!=='requested')return json({error:'invalid_loan_state',status:l.status},409);
 const {error:e}=await s.from('loans').update({status:'rejected',closed_at:new Date().toISOString(),disbursement_note:note||'Solicitação não liberada pelo Admin'}).eq('id',loanId).eq('status','requested');if(e)return json({error:'loan_update_failed'},500);
 await s.from('audit_log').insert({actor_user_id:admin.id,action:'manual_loan_request_rejected',entity_type:'loan',entity_id:loanId,details:{note:note||null}});
 return json({ok:true,status:'rejected'});
});