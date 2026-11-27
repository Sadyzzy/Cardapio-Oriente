// Gera public/config.js a partir de variáveis de ambiente (Vercel ou .env local).
// Assim nenhuma chave fica gravada no repositório do GitHub.
const fs = require("fs");
const path = require("path");

const raiz = path.join(__dirname, "..");

// Lê .env local (opcional, só para testar no seu computador)
const envFile = path.join(raiz, ".env");
if (fs.existsSync(envFile)) {
  fs.readFileSync(envFile, "utf8").split(/\r?\n/).forEach(function (l) {
    const m = l.match(/^\s*([A-Z_]+)\s*=\s*(.*?)\s*$/);
    if (m && !(m[1] in process.env)) process.env[m[1]] = m[2].replace(/^["']|["']$/g, "");
  });
}

function falha(msg) {
  console.error("\n✖ " + msg + "\n");
  process.exit(1);
}

// Nomes próprios (evitam conflito com variáveis criadas pela integração Supabase da Vercel).
// Se não existirem, usa os nomes antigos como alternativa.
const url = (process.env.CARDAPIO_SUPABASE_URL || process.env.SUPABASE_URL || "").trim();
const key = (process.env.CARDAPIO_SUPABASE_KEY || process.env.SUPABASE_ANON_KEY || "").trim();

if (!url || !key) {
  falha("Defina CARDAPIO_SUPABASE_URL e CARDAPIO_SUPABASE_KEY (Vercel > Settings > Environment Variables).");
}
if (!/^https:\/\/[a-z0-9-]+\.supabase\.co\/?$/.test(url)) {
  falha("A URL do Supabase é inválida. Esperado algo como https://abcdefgh.supabase.co");
}

// Trava de segurança: recusa chave secreta / service_role
if (/^sb_secret_/.test(key)) {
  falha("Essa é a chave SECRETA do Supabase. Use só a publishable/anon. Gere uma nova chave secreta no painel, pois esta foi exposta.");
}
if (key.split(".").length === 3) {
  let role;
  try {
    role = JSON.parse(Buffer.from(key.split(".")[1], "base64url").toString("utf8")).role;
  } catch (e) {
    falha("A chave do Supabase não é válida.");
  }
  if (role !== "anon") {
    falha("Essa chave tem role '" + role + "' (service_role?). Use SOMENTE a chave anon. Rotacione a chave exposta no Supabase.");
  }
} else if (!/^sb_publishable_/.test(key)) {
  falha("A chave do Supabase não parece uma chave pública (anon ou sb_publishable_...).");
}

const saida =
  "// Arquivo GERADO no build (scripts/gerar-config.js). Não edite nem versione.\n" +
  "var SUPABASE_URL = " + JSON.stringify(url.replace(/\/$/, "")) + ";\n" +
  "var SUPABASE_ANON_KEY = " + JSON.stringify(key) + ";\n";

fs.writeFileSync(path.join(raiz, "public", "config.js"), saida);
console.log("✔ public/config.js gerado.");
