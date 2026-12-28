# CrediFlow Android — fonte própria (2.1.0+)

App refeito do zero em Java (Activity única + telas programáticas), sem
patch/smali sobre o APK base antigo e sem Gradle. Pacote
`br.com.guerravpn.crediflow.app`, minSdk 26, target 35.

## Estrutura
- `src/br/com/guerravpn/crediflow/app/MainActivity.java` — cliente (login,
  cadastro/status/ativação, home, empréstimos, simular, solicitar, pagar
  antecipado/todos, perfil, atualização interna com barrinha).
- `AdminScreens.java` — painel ADM (resumo, comprovantes agrupados,
  clientes/detalhe/histórico, capital, solicitações, cadastros, crash, CSV,
  versão mínima/mensagem).
- `Ui.java` — sistema visual das prints (tokens em `../telas-2.1.0/SPEC.md`).
- `Api.java` — transporte Supabase (HttpURLConnection + org.json, refresh 401).
- `Fmt.java`, `CrashReporter.java`.
- `Config.java` é **gerado** por `build.sh` a partir de `api-config.txt`
  (BASE/KEY publishable). Não commitar `api-config.txt` nem `Config.java`
  se o repositório for público; a chave já vai embutida no APK distribuído.
- Contrato de API: `../api-spec-2.1.0.md`. Renders: `../telas-2.1.0/`.

## Build (unsigned)
```bash
./build.sh   # usa ../tools (jdk, aapt2/d8/zipalign, platform android-35)
```
Gera `../CrediFlow-v2.1.0-build210-unsigned.apk`. Assinatura/publicação fora
daqui: assinar com a chave GuerraVPN, upload manual em `app/releases/downloads/`,
conferir SHA do raw e só então publicar `manifest.json`.
