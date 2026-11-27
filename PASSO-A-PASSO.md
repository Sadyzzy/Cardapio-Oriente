# Cardápio com painel do dono (Supabase + Vercel)

## 1. Criar o banco (grátis)
1. Crie uma conta em supabase.com e clique em **New project** (anote a senha do banco, mas ela não será usada no site).
2. Abra `schema.sql` e troque **EMAIL_DO_DONO** (5 vezes) pelo e-mail do dono, em letras minúsculas.
3. No Supabase: **SQL Editor** → cole o conteúdo → **Run**.

## 2. Criar o login do dono e travar cadastros
1. **Authentication → Users → Add user** → e-mail do dono + senha forte (marque "Auto confirm user").
2. Em **Authentication → Sign In / Providers** (ou "Settings"), **desligue "Allow new users to sign up"**.

## 3. Pegar as chaves
1. **Project Settings → API** (ou botão **Connect**).
2. Copie a **Project URL** e a chave **anon / publishable**.
3. Cole as duas no arquivo `config.js`.
**Nunca use a chave secreta (service_role) em nenhum arquivo do site.**

## 4. Publicar
Na Vercel, no projeto do cardápio, substitua `index.html` e adicione `admin.html` e `config.js`. Faça o deploy.

## 5. Usar
- Clientes: o endereço de sempre (o QR code não muda).
- Dono: `https://cardapiooriente.vercel.app/admin.html`
  Altera nome e preço, esconde itens e cria promoção (preço, selo, início e fim) em "Promoção".

## Observações
- Plano grátis do Supabase pausa se ficar cerca de 1 semana sem acesso. Se pausar, abra o projeto no painel e clique em **Resume project**.
- Se o banco estiver fora do ar, o site mostra uma cópia do cardápio guardada no `index.html` (atualize essa cópia só quando mudar muito).
