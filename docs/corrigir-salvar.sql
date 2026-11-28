-- Corrige "Erro ao salvar": recria as regras do dono com o e-mail em um único lugar.
-- Troque EMAIL_DO_DONO (1 vez) e rode no SQL Editor do Supabase.

create or replace function public.eh_dono() returns boolean
language sql stable as $$
  select lower(coalesce(auth.jwt() ->> 'email', '')) = lower('EMAIL_DO_DONO')
$$;

drop policy if exists "dono le" on public.items;
drop policy if exists "dono cria" on public.items;
drop policy if exists "dono altera" on public.items;
drop policy if exists "dono apaga" on public.items;

create policy "dono le" on public.items for select to authenticated using (public.eh_dono());
create policy "dono cria" on public.items for insert to authenticated with check (public.eh_dono());
create policy "dono altera" on public.items for update to authenticated using (public.eh_dono()) with check (public.eh_dono());
create policy "dono apaga" on public.items for delete to authenticated using (public.eh_dono());
