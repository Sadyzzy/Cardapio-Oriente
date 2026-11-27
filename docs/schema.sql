-- ATENÇÃO: preencha o e-mail real SOMENTE no SQL Editor do Supabase. Neste arquivo (GitHub) mantenha EMAIL_DO_DONO.
-- 1) TROQUE EMAIL_DO_DONO (nas 5 ocorrências abaixo) pelo e-mail do dono, em letras minúsculas.
-- 2) Cole tudo no SQL Editor do Supabase e clique em Run.

create table public.items (
  id bigint generated always as identity primary key,
  ordem int not null default 0,
  categoria text not null,
  nome text not null,
  descricao text,
  preco numeric(8,2),
  ativo boolean not null default true,
  promo_preco numeric(8,2),
  promo_selo text,
  promo_inicio timestamptz,
  promo_fim timestamptz
);

alter table public.items enable row level security;

-- Clientes (sem login): só LEEM itens visíveis.
create policy "publico le itens visiveis" on public.items for select to anon using (ativo);

-- Dono (e somente esse e-mail): lê tudo, cria, altera e apaga.
create policy "dono le" on public.items for select to authenticated using ((auth.jwt() ->> 'email') = 'EMAIL_DO_DONO');
create policy "dono cria" on public.items for insert to authenticated with check ((auth.jwt() ->> 'email') = 'EMAIL_DO_DONO');
create policy "dono altera" on public.items for update to authenticated using ((auth.jwt() ->> 'email') = 'EMAIL_DO_DONO') with check ((auth.jwt() ->> 'email') = 'EMAIL_DO_DONO');
create policy "dono apaga" on public.items for delete to authenticated using ((auth.jwt() ->> 'email') = 'EMAIL_DO_DONO');

-- Cardápio atual
insert into public.items (ordem, categoria, nome, descricao, preco) values
(10,'Cardápio','Pão na chapa',null,6.00),
(20,'Cardápio','Pão na chapa com requeijão',null,8.00),
(30,'Cardápio','Pão com ovo',null,12.90),
(40,'Cardápio','Misto quente',null,14.00),
(50,'Cardápio','Lanche natural',null,12.00),
(60,'Cardápio','Queijo quente',null,16.00),
(70,'Lanches','Pão com linguiça',null,18.00),
(80,'Lanches','X-Burger',null,29.90),
(90,'Lanches','X-Salada',null,32.90),
(100,'Lanches','Chicken Burger',null,32.90),
(110,'Lanches','X-Peto',null,39.90),
(120,'Lanches','Adicionais: Bacon R$ 2,00 | Ovo R$ 4,00',null,null),
(130,'Caldinhos','Caldo verde',null,19.90),
(140,'Caldinhos','Caldo de feijão',null,19.90),
(150,'Caldinhos','Quererinha',null,19.90),
(160,'Caldinhos','Caldo de costela',null,19.90),
(170,'Açaí da Arena','Açaí da Arena','Copo 500 ml',21.90),
(180,'Açaí da Arena','Adicionais R$ 3,00: Granola | Leite em pó | Paçoca | Leite condensado | Confete',null,null),
(190,'Petiscos','Torresmo grande',null,69.90),
(200,'Petiscos','Torresmo pequeno',null,39.90),
(210,'Petiscos','Bolinho de gorgonzola',null,36.90),
(220,'Petiscos','Bolinho de fraldinha','8 unidades',36.90),
(230,'Petiscos','Porção de pastel','10 unidades',26.90),
(240,'Petiscos','Porção de batata com queijo',null,35.00),
(250,'Petiscos','Porção de contra-filé',null,55.90),
(260,'Petiscos','Porção de frango crocante',null,55.90),
(270,'Petiscos','Porção de tilápia',null,69.90),
(280,'Petiscos','Gyosa','10 unidades',32.50),
(290,'Petiscos','Mandioca frita',null,27.90),
(300,'Petiscos','Porção de mini salgados','Bolinha de queijo e coxinha, 10 unidades',12.90),
(310,'Drinks','Mojito Tradicional','Rum branco, limão, hortelã, açúcar, água com gás',29.90),
(320,'Drinks','Manga Sunset','Vodka, manga, maracujá, limão, grenadine',29.90),
(330,'Drinks','Sex on the Beach','Vodka, licor de pêssego, suco de laranja, grenadine',29.90),
(340,'Drinks','Brisa do Oriente','Cachaça, água de coco, suco de abacaxi, limão, charope de erva-cidreira, hortelã, água com gás',29.90),
(350,'Drinks','Caipirinha de cachaça ou saquê','Cachaça (ou saquê), limão, açúcar, gelo',25.00),
(360,'Drinks','Gin Tropical, melancia ou tônica','Gin, água tônica, melancia ou fruta, limão, gelo',29.90),
(370,'Drinks','Baldinho Império Lager 600 ml (3 cervejas)',null,35.10);
