-- Run this once in Supabase Dashboard > SQL Editor.
-- The policy binds dashboard access to the admin Auth user created for this project.

create table if not exists public.applications (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  status text not null default 'Neu'
    check (status in ('Neu', 'In Prüfung', 'Kontaktiert', 'Abgelehnt')),
  answers jsonb not null
    check (jsonb_typeof(answers) = 'object')
);

alter table public.applications enable row level security;
revoke all on public.applications from public, anon, authenticated;
grant insert (status, answers) on public.applications to anon;
grant select on public.applications to authenticated;
grant update (status) on public.applications to authenticated;

drop policy if exists "Anonymous can submit applications" on public.applications;
create policy "Anonymous can submit applications"
  on public.applications for insert to anon
  with check (status = 'Neu' and jsonb_typeof(answers) = 'object');

drop policy if exists "Configured admin can read applications" on public.applications;
create policy "Configured admin can read applications"
  on public.applications for select to authenticated
  using (auth.uid() = 'e6288f9d-ee16-4974-a1a2-5b96e881a0ad'::uuid);

drop policy if exists "Configured admin can update applications" on public.applications;
create policy "Configured admin can update applications"
  on public.applications for update to authenticated
  using (auth.uid() = 'e6288f9d-ee16-4974-a1a2-5b96e881a0ad'::uuid)
  with check (auth.uid() = 'e6288f9d-ee16-4974-a1a2-5b96e881a0ad'::uuid);
