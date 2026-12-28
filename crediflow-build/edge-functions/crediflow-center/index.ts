import "jsr:@supabase/functions-js/edge-runtime.d.ts";

// 2.0.0 oficial: o manifesto NÃO é mais hardcoded nesta função (estava preso em
// 1.9.4/build 194, downloadUrl null — a "atualização de 1900" da tela do
// perfil). A fonte da verdade é o manifest.json publicado junto do APK na
// branch app/releases pelo workflow de publicação; esta função só o repassa.
// Publicar uma versão nova = APK assinado + manifest.json atualizados lá;
// nenhuma edição/deploy desta função é necessária por versão.
const MANIFEST_URL = "https://raw.githubusercontent.com/GuerraVPN/Tarefas/app/releases/manifest.json";
const CHANNEL = "beta";
const cors = { "access-control-allow-origin": "*", "access-control-allow-methods": "GET,OPTIONS", "access-control-allow-headers": "content-type" };
const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), { status, headers: { ...cors, "content-type": "application/json; charset=utf-8", "cache-control": "no-store", "x-content-type-options": "nosniff" } });

// Item 12 (2.0.1): versão mínima e mensagem ao cliente vivem em app_config
// (editável pelo admin, leitura pública via RLS) e são mescladas ao manifesto.
// Qualquer falha aqui cai para os valores do manifest.json — a tela de
// atualização nunca quebra por causa da config.
const loadAppConfig = async () => {
  try {
    const base = Deno.env.get("SUPABASE_URL");
    const anon = Deno.env.get("SUPABASE_ANON_KEY");
    if (!base || !anon) return null;
    const r = await fetch(`${base}/rest/v1/app_config?select=minimum_version_code,client_message&id=eq.true`, {
      headers: { apikey: anon, authorization: `Bearer ${anon}` },
      cache: "no-store",
    });
    if (!r.ok) return null;
    const rows = await r.json();
    return Array.isArray(rows) && rows.length ? rows[0] : null;
  } catch {
    return null;
  }
};

const loadManifest = async () => {
  const [r, config] = await Promise.all([
    fetch(MANIFEST_URL, { cache: "no-store" }),
    loadAppConfig(),
  ]);
  if (!r.ok) throw new Error(`manifest_http_${r.status}`);
  const d = await r.json();
  const versionCode = Number(d?.versionCode || 0);
  if (!versionCode || !d?.downloadUrl) throw new Error("manifest_invalid");
  const configMinimum = Number(config?.minimum_version_code || 0);
  return {
    app: "CrediFlow",
    channel: String(d.channel || CHANNEL),
    versionCode,
    versionName: String(d.versionName || ""),
    mandatory: Boolean(d.mandatory),
    minimumSupportedVersionCode: configMinimum > 0
      ? configMinimum
      : Number(d.minimumSupportedVersionCode || 190),
    message: config?.client_message ? String(config.client_message)
      : (d.message ? String(d.message) : null),
    changelog: Array.isArray(d.changelog) ? d.changelog.map(String) : [],
    sha256: d.sha256 ? String(d.sha256) : null,
    size: d.size ? Number(d.size) : null,
    published: true,
    downloadUrl: String(d.downloadUrl),
  };
};

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: cors });
  if (req.method !== "GET") return json({ error: "method_not_allowed" }, 405);
  const u = new URL(req.url);
  let manifest;
  try {
    manifest = await loadManifest();
  } catch (e) {
    return json({ error: "manifest_unavailable", detail: String((e as Error)?.message || e) }, 502);
  }
  if (u.searchParams.get("manifest") === "1") return json(manifest);
  if (u.searchParams.get("download") === "1") {
    return new Response(null, { status: 302, headers: { ...cors, location: manifest.downloadUrl, "cache-control": "no-store" } });
  }
  const items = manifest.changelog.map((x: string) => `<li>${x}</li>`).join("");
  return new Response(`<!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><style>body{margin:0;background:#061426;color:#fff;font:16px system-ui,-apple-system,sans-serif}.wrap{max-width:680px;margin:auto;padding:24px}.card{background:#102945;border:1px solid #24476d;border-radius:22px;padding:22px;box-shadow:0 14px 35px #0004}h1{margin:0 0 6px;font-size:28px}.tag{display:inline-block;background:#2387ff22;color:#69aaff;border:1px solid #2387ff55;border-radius:999px;padding:6px 10px;font-weight:700}.ok{color:#58d68d;font-weight:800;font-size:18px}.muted{color:#a9b8cd;line-height:1.5}ul{padding-left:22px;color:#d7e2ef;line-height:1.65}.box{margin-top:18px;padding:14px;border-radius:14px;background:#081b30;border:1px solid #1d3a5b}.btn{display:block;text-align:center;text-decoration:none;background:#2387ff;color:#fff;font-weight:800;padding:13px;border-radius:13px;margin-top:14px}</style></head><body><main class="wrap"><section class="card"><span class="tag">OFICIAL</span><h1>Atualizações</h1><p class="ok">Versão mais atual: ${manifest.versionName} · build ${manifest.versionCode}</p><div class="box"><b>O que há nesta versão</b><ul>${items}</ul></div><a class="btn" href="${manifest.downloadUrl}">Baixar atualização</a></section></main></body></html>`, { headers: { ...cors, "content-type": "text/html; charset=utf-8", "cache-control": "no-store" } });
});
