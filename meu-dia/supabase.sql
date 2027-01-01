create table public.itens (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  aba text not null check (aba in ('hoje','treino')),
  texto text not null,
  detalhe text,
  dia int check (dia between 0 and 6),
  feito_em date,
  criado_em timestamptz not null default now()
);
alter table public.itens enable row level security;
create policy "somente o dono" on public.itens for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
revoke all on public.itens from anon;
grant select, insert, update, delete on public.itens to authenticated;
