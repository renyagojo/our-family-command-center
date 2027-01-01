-- Run the first section in Supabase SQL Editor. Then create both app accounts,
-- copy their UUIDs from Authentication > Users, replace the placeholders below,
-- and run the final INSERT separately.
create table if not exists public.family_members(
 family_id uuid not null, user_id uuid not null references auth.users(id) on delete cascade,
 role text not null default 'member' check(role in ('owner','member')),
 created_at timestamptz not null default now(), primary key(family_id,user_id)
);
create table if not exists public.family_items(
 id uuid primary key default gen_random_uuid(), family_id uuid not null,
 module text not null check(module in ('schedules','meals','health','packing','activities','household','finances','family')),
 title text not null, due_date date, person text not null default 'Everyone',
 amount numeric(12,2), meta text not null default '', notes text not null default '',
 is_done boolean not null default false, created_by uuid not null references auth.users(id),
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create index if not exists family_items_family_module_date_idx on public.family_items(family_id,module,due_date);
alter table public.family_members enable row level security;
alter table public.family_items enable row level security;
drop policy if exists "read own membership" on public.family_members;
create policy "read own membership" on public.family_members for select to authenticated using(user_id=auth.uid());
drop policy if exists "family read" on public.family_items;
create policy "family read" on public.family_items for select to authenticated using(exists(select 1 from public.family_members m where m.family_id=family_items.family_id and m.user_id=auth.uid()));
drop policy if exists "family insert" on public.family_items;
create policy "family insert" on public.family_items for insert to authenticated with check(created_by=auth.uid() and exists(select 1 from public.family_members m where m.family_id=family_items.family_id and m.user_id=auth.uid()));
drop policy if exists "family update" on public.family_items;
create policy "family update" on public.family_items for update to authenticated using(exists(select 1 from public.family_members m where m.family_id=family_items.family_id and m.user_id=auth.uid())) with check(exists(select 1 from public.family_members m where m.family_id=family_items.family_id and m.user_id=auth.uid()));
drop policy if exists "family delete" on public.family_items;
create policy "family delete" on public.family_items for delete to authenticated using(exists(select 1 from public.family_members m where m.family_id=family_items.family_id and m.user_id=auth.uid()));
-- After creating Mom and Dad accounts, replace both placeholders and run:
-- insert into public.family_members(family_id,user_id,role) values
-- ('11111111-1111-4111-8111-111111111111','MOM_AUTH_USER_UUID','owner'),
-- ('11111111-1111-4111-8111-111111111111','DAD_AUTH_USER_UUID','member');
