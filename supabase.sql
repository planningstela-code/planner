create table public.planner_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  day date not null, -- em prioridades e notas, é a segunda-feira da semana
  kind text not null check (kind in ('task','priority','note')),
  text text not null check (char_length(text) between 1 and 200),
  done boolean not null default false,
  created_at timestamptz not null default now()
);

create index on public.planner_items (user_id, day);

alter table public.planner_items enable row level security;

revoke all on public.planner_items from anon;
grant select, insert, update, delete on public.planner_items to authenticated;

create policy "cada pessoa acessa só os seus itens"
  on public.planner_items for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
