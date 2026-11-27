create table if not exists public.dorama_lists (
  user_id uuid primary key references auth.users(id) on delete cascade,
  items jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.dorama_lists enable row level security;

drop policy if exists "Users can manage their own dorama list" on public.dorama_lists;
create policy "Users can manage their own dorama list"
on public.dorama_lists
for all
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- Necessário para atualizar a lista aberta em outro aparelho em tempo real.
alter publication supabase_realtime add table public.dorama_lists;

