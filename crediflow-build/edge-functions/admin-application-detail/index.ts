import { createClient } from '@supabase/supabase-js';
const j=(b:unknown,s=200)=>new Response(JSON.stringify(b),{status:s,headers:{'content-type':'application/json; charset=utf-8'}});
Deno.serve(async(req)=>{
 if(req.method!=='POST')return j({error:'method_not_allowed'},405);
 const url=Deno.env.get('SUPABASE_URL')!,key=Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;const s=createClient(url,key,{auth:{persistSession:false,autoRefreshToken:false}});
 const h=req.headers.get('authorization')||'',token=h.startsWith('Bearer ')?h.slice(7):'';if(!token)return j({error:'unauthorized'},401);const {data:u}=await s.auth.getUser(token);if(!u.user||u.user.app_metadata?.role!=='admin')return j({error:'forbidden'},403);
 const b=await req.json().catch(()=>null) as any;const id=String(b?.applicationId??'');if(!id)return j({error:'application_id_required'},400);
 const {data:app}=await s.from('credit_applications').select('*').eq('id',id).maybeSingle();if(!app)return j({error:'application_not_found'},404);
 const {data:v}=await s.from('application_verification').select('*').eq('application_id',id).maybeSingle();
 const {data:docs}=await s.from('application_documents').select('*').eq('application_id',id).order('created_at',{ascending:true});
 const enriched=[];for(const d of docs??[]){const {data:signed}=await s.storage.from('crediflow-identity').createSignedUrl(d.storage_path,600);enriched.push({...d,signed_url:signed?.signedUrl??null});}
 const {data:cr}=await s.from('application_correction_requests').select('*').eq('application_id',id).order('requested_at',{ascending:false}).limit(1).maybeSingle();
 return j({application:app,verification:v,documents:enriched,correction:cr});
});