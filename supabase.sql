-- Das Plattenregal: einmal im Supabase-SQL-Editor ausführen,
-- NACHDEM unter Authentication → Users Ihr eigener Benutzer angelegt wurde.

create table if not exists public.admins (uid uuid primary key);
insert into public.admins(uid) select id from auth.users on conflict do nothing;
alter table public.admins enable row level security;

create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public
as $$ select exists(select 1 from public.admins where uid = auth.uid()) $$;

create table if not exists public.records (
  id      text primary key,
  artist  text not null,
  title   text not null,
  genre   text not null default 'Sonstiges',
  year    text not null default '',
  label   text not null default '',
  color   text not null default '#888888',
  front   text not null default '',
  back    text not null default '',
  tracks  jsonb,
  barcode text not null default '',
  added   bigint not null default (extract(epoch from now()) * 1000)::bigint
);
alter table public.records enable row level security;

drop policy if exists "alle lesen" on public.records;
drop policy if exists "admin schreibt" on public.records;
create policy "alle lesen" on public.records for select to anon, authenticated using (true);
create policy "admin schreibt" on public.records for all to authenticated using (public.is_admin()) with check (public.is_admin());

grant select on public.records to anon;
grant select, insert, update, delete on public.records to authenticated;

insert into storage.buckets (id, name, public) values ('covers', 'covers', true) on conflict (id) do nothing;
drop policy if exists "admin lädt hoch" on storage.objects;
drop policy if exists "admin löscht" on storage.objects;
create policy "admin lädt hoch" on storage.objects for insert to authenticated with check (bucket_id = 'covers' and public.is_admin());
create policy "admin löscht" on storage.objects for delete to authenticated using (bucket_id = 'covers' and public.is_admin());
