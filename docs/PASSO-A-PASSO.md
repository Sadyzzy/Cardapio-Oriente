# Cardápio com painel do dono (Supabase + Vercel)

## 1. Criar o banco (grátis)
1. Crie uma conta em supabase.com e clique em **New project** (a senha do banco não é usada no site; guarde num gerenciador de senhas, nunca no projeto).
2. Abra `docs/schema.sql`, **copie o conteúdo**, troque **EMAIL_DO_DONO** (só 1 vez, dentro da função `eh_dono`) pelo e-mail do dono e cole no **SQL Editor** → **Run**.
   *Faça a troca só no editor do Supabase; não salve o e-mail real no arquivo do GitHub.*

## 2. Criar o login do dono e travar cadastros
1. **Authentication → Users → Add user** → e-mail do dono + senha forte (marque "Auto confirm user").
2. Em **Authentication → Sign In / Providers**, **desligue "Allow new users to sign up"**.

## 3. Pegar as chaves
**Project Settings → API**: copie a **Project URL** e a chave **anon / publishable**.
**Nunca use a chave secreta (service_role / sb_secret_) em lugar nenhum do site.**

## 4. Publicar (as chaves ficam na Vercel, não no GitHub)
1. Suba o projeto no GitHub (o `.gitignore` já impede `.env` e `config.js`).
2. Na Vercel: **Settings → Environment Variables** e crie:
   - `CARDAPIO_SUPABASE_URL` = Project URL
   - `CARDAPIO_SUPABASE_KEY` = chave anon / publishable
3. **Settings → General → Build & Development Settings**: deixe Build Command e Output Directory sem sobrescrever (o `vercel.json` já define). Faça o **Redeploy**.
   O build gera o `config.js` sozinho e **falha** se alguém colocar uma chave secreta.

## 5. Usar
- Clientes: o endereço de sempre (o QR code não muda).
- Dono: `https://cardapiooriente.vercel.app/admin`

## Testar no computador (opcional)
Copie `.env.example` para `.env`, preencha, rode `node scripts/gerar-config.js` e abra a pasta `public/` com um servidor local.

## Sobre segurança (leia uma vez)
- A chave **anon/publishable é pública por natureza**: o navegador sempre a enxerga, em qualquer site com Supabase. Ela não dá poder sozinha; quem protege os dados são as regras **RLS** do `schema.sql` (visitantes só leem itens visíveis; só o e-mail do dono altera).
- Por isso o que importa: cadastro público desligado, senha forte do dono e **nunca** expor a chave secreta/senha do banco.
- Se uma chave secreta ou a senha do banco já foi para o GitHub alguma vez: **troque-as** no Supabase (Settings → API / Database). Apagar o arquivo não remove do histórico do Git.

## Se aparecer "Erro ao salvar"
Rode `docs/corrigir-salvar.sql` no SQL Editor (trocando EMAIL_DO_DONO) e entre de novo no painel.

## Observações
- Plano grátis do Supabase pausa após ~1 semana sem acesso. Se pausar, clique em **Resume project**.
- Se o banco estiver fora do ar, o site mostra a cópia do cardápio guardada no `public/index.html`.
- A política de segurança (CSP) está no `vercel.json`. Se um dia usar domínio próprio no Supabase, adicione-o em `connect-src`.
