-- SYSTEM · PLAN 100 DÍAS — tabla de sincronización
-- Pegar entero en Supabase → SQL Editor → Run. Se puede ejecutar más de una vez.
--
-- Una fila por usuario y clave: cada día ("d:2027-01-02"), "clients" y "hitos".
-- m = momento del último cambio en milisegundos. Entre dos dispositivos gana el m más alto.

create table if not exists public.plan_items (
  user_id uuid   not null default auth.uid() references auth.users (id) on delete cascade,
  k       text   not null check (char_length(k) <= 20),
  v       jsonb,
  m       bigint not null,
  primary key (user_id, k)
);

-- Cada usuario solo ve y toca sus propias filas.
alter table public.plan_items enable row level security;

drop policy if exists "plan_items leer lo propio"   on public.plan_items;
drop policy if exists "plan_items crear lo propio"  on public.plan_items;
drop policy if exists "plan_items editar lo propio" on public.plan_items;

create policy "plan_items leer lo propio" on public.plan_items
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "plan_items crear lo propio" on public.plan_items
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "plan_items editar lo propio" on public.plan_items
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

revoke all on public.plan_items from anon;
grant select, insert, update on public.plan_items to authenticated;

-- Un cambio antiguo nunca pisa a uno más nuevo, aunque llegue después.
create or replace function public.plan_items_newest_wins() returns trigger
language plpgsql as $$
begin
  if new.m <= old.m then
    return null;
  end if;
  return new;
end $$;

drop trigger if exists plan_items_newest_wins on public.plan_items;
create trigger plan_items_newest_wins before update on public.plan_items
  for each row execute function public.plan_items_newest_wins();
