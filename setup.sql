create table if not exists public.lifecraft_saves (
 user_id uuid primary key references auth.users(id) on delete cascade,
 revision bigint not null check (revision > 0),
 data jsonb not null
);
alter table public.lifecraft_saves enable row level security;
revoke all on public.lifecraft_saves from anon;
grant select, insert, update on public.lifecraft_saves to authenticated;
create policy "read own save" on public.lifecraft_saves for select to authenticated using ((select auth.uid()) = user_id);
create policy "insert own save" on public.lifecraft_saves for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "update own save" on public.lifecraft_saves for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
